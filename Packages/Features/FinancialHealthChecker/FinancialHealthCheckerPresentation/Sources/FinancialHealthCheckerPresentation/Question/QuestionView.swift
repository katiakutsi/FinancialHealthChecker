import SwiftUI
import DesignSystem
import FinancialHealthCheckerDomain

struct QuestionView: View {
    let viewModel: QuestionViewModel
    let progress: QuestionProgress
    @State private var numberText = ""
    @State private var barProgress: Double?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: PSpacing.large) {
                if viewModel.notice == .startedOver {
                    Text("We couldn't find your previous session, so this is a new one.")
                        .pFont(.bodySm).foregroundStyle(PColor.textSecondary)
                }
                Text(viewModel.question.title)
                    .pFont(.headingSm).foregroundStyle(PColor.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                if let description = viewModel.question.description {
                    Text(description).pFont(.bodyMd).foregroundStyle(PColor.textSecondary)
                }

                input

                if viewModel.problem == .tryAgain {
                    Text("Couldn't reach the server. Check your connection and tap Submit again.")
                        .pFont(.bodySm).foregroundStyle(PColor.textSecondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(PSpacing.xxLarge)
        }
        .background(PColor.background)
        .safeAreaInset(edge: .bottom) {
            PButton(title: "Submit", isLoading: viewModel.isSubmitting) {
                Task { await viewModel.submit() }
            }
            .disabled(!viewModel.canSubmit)
            .padding(.horizontal, PSpacing.xxLarge)
            .padding(.bottom, PSpacing.large)
            .background(PColor.background)
        }
        .safeAreaInset(edge: .top, spacing: 0) {
            PProgressBar(progress: barProgress ?? fraction(progress.current - 1))
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.4)) {
                barProgress = fraction(progress.current)
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Step \(progress.current) of \(progress.total)")
                    .pFont(.bodyLg).foregroundStyle(PColor.textPrimary)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarRole(.editor)
        .toolbarBackground(PColor.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    @ViewBuilder
    private var input: some View {
        switch viewModel.question.kind {
        case .singleChoice:
            ForEach(viewModel.question.options, id: \.id) { option in
                OptionRow(
                    title: option.title,
                    indicator: .radio,
                    isSelected: isSelected(option.id)
                ) {
                    viewModel.answer = .single(option.id)
                }
            }
        case .multipleChoice:
            ForEach(viewModel.question.options, id: \.id) { option in
                OptionRow(title: option.title, indicator: .checkbox,
                          isSelected: isSelected(option.id)) {
                    toggle(option.id)
                }
            }
        case .number:
            PTextField(
                text: $numberText,
                placeholder: numberPlaceholder,
                errorMessage: fixAnswerMessage,
                isNumeric: true,
                focusOnAppear: true
            )
            .onChange(of: numberText) { _, text in
                viewModel.answer = Double(text).map { .number($0) }
            }
        case .unsupported(let type):
            Text("This question type (\(type)) isn't supported.")
                .pFont(.bodyMd).foregroundStyle(PColor.textSecondary)
        }

        if viewModel.question.kind != .number, let fixAnswerMessage {
            Text(fixAnswerMessage).pFont(.bodySm).foregroundStyle(PColor.error)
        }
    }

    private var fixAnswerMessage: String? {
        if case .fixAnswer(let message) = viewModel.problem { return message }
        return nil
    }

    private func isSelected(_ id: String) -> Bool {
        switch viewModel.answer {
        case .single(let selected):   selected == id
        case .multiple(let selected): selected.contains(id)
        default:                      false
        }
    }

    private func toggle(_ id: String) {
        var ids: [String] = []
        if case .multiple(let current) = viewModel.answer {
            ids = current
        }
        if let index = ids.firstIndex(of: id) {
            ids.remove(at: index)
        } else {
            ids.append(id)
        }
        viewModel.answer = ids.isEmpty ? nil : .multiple(ids)
    }
    
    private func fraction(_ step: Int) -> Double {
        progress.total > 0 ? Double(step) / Double(progress.total) : 0
    }
    
    private var numberPlaceholder: String {
        let rules = viewModel.question.validation
        switch (rules.min, rules.max) {
        case let (min?, max?): return "\(min.formatted()) – \(max.formatted())"
        case let (min?, nil):  return "At least \(min.formatted())"
        case let (nil, max?):  return "Up to \(max.formatted())"
        case (nil, nil):       return "Enter a number"
        }
    }
}
