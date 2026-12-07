import SwiftUI
import DesignSystem
import FinancialHealthCheckerDomain

struct QuestionView: View {
    let viewModel: QuestionViewModel
    let progress: QuestionProgress
    @State private var numberText = ""
    @State private var barProgress: Double?

    var body: some View {
        content
            .safeAreaInset(edge: .bottom) {
                submitButton
            }
            .safeAreaInset(edge: .top, spacing: 0) {
                progressBar
            }
            .onAppear {
                withAnimation(.easeOut(duration: 0.4)) {
                    barProgress = fraction(progress.current)
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(.questionTitle(progress.current, progress.total))
                        .pFont(.bodyLg).foregroundStyle(PColor.textPrimary)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarRole(.editor)
            .toolbarBackground(PColor.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
    }
    
    private var content: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: PSpacing.large) {
                startedOverNotice
                questionTitle
                questionDescription
                input
                networkError
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(PSpacing.xxLarge)
        }
        .background(PColor.background)
    }
    
    @ViewBuilder
    private var startedOverNotice: some View {
        if viewModel.notice == .startedOver {
            Text(.startedOverNotice)
                .pFont(.bodySm).foregroundStyle(PColor.textSecondary)
        }
    }
    
    @ViewBuilder
    private var questionTitle: some View {
        Text(viewModel.question.title)
            .pFont(.headingSm).foregroundStyle(PColor.textPrimary)
            .fixedSize(horizontal: false, vertical: true)
    }
    
    @ViewBuilder
    private var questionDescription: some View {
        if let description = viewModel.question.description {
            Text(description).pFont(.bodyMd).foregroundStyle(PColor.textSecondary)
        }
    }
    
    @ViewBuilder
    private var networkError: some View {
        if viewModel.problem == .tryAgain {
            Text(.networkError)
                .pFont(.bodySm).foregroundStyle(PColor.textSecondary)
        }
    }

    @ViewBuilder
    private var input: some View {
        switch viewModel.question.kind {
        case .singleChoice:
            singleChoice
        case .multipleChoice:
            multipleChoice
        case .number:
            numberField
        case .unsupported(let type):
            Text(.unsupportedQuestionType(type))
                .pFont(.bodyMd).foregroundStyle(PColor.textSecondary)
        }

        if viewModel.question.kind != .number, let fixAnswerMessage = viewModel.fixAnswerMessage {
            Text(fixAnswerMessage).pFont(.bodySm).foregroundStyle(PColor.error)
        }
    }
    
    private var singleChoice: some View {
        ForEach(viewModel.question.options, id: \.id) { option in
            OptionRow(
                title: option.title,
                indicator: .radio,
                isSelected: viewModel.isSelected(option.id)
            ) {
                viewModel.answer = .single(option.id)
            }
        }
    }
    
    private var multipleChoice: some View {
        ForEach(viewModel.question.options, id: \.id) { option in
            OptionRow(title: option.title, indicator: .checkbox,
                      isSelected: viewModel.isSelected(option.id)) {
                viewModel.toggle(option.id)
            }
        }
    }
    
    private var numberField: some View {
        PTextField(
            text: $numberText,
            placeholder: viewModel.numberPlaceholder,
            errorMessage: viewModel.fixAnswerMessage,
            isNumeric: true,
            focusOnAppear: true
        )
        .onChange(of: numberText) { _, text in
            viewModel.answer = Double(text).map { .number($0) }
        }
    }
    
    private var submitButton: some View {
        PButton(title: String(localized: .submit), isLoading: viewModel.isSubmitting) {
            Task {
                await viewModel.submit()
            }
        }
        .disabled(!viewModel.canSubmit)
        .padding(.horizontal, PSpacing.xxLarge)
        .padding(.bottom, PSpacing.large)
        .background(PColor.background)
    }
    
    private var progressBar: some View {
        PProgressBar(progress: barProgress ?? fraction(progress.current - 1))
    }
    
    private func fraction(_ step: Int) -> Double {
        progress.total > 0 ? Double(step) / Double(progress.total) : 0
    }
}
