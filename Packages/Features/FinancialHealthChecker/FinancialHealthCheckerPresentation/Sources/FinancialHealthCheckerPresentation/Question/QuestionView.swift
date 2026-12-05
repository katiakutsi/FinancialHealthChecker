import SwiftUI
import FinancialHealthCheckerDomain

struct QuestionView: View {
    let viewModel: QuestionViewModel
    let progress: QuestionProgress
    @State private var numberText = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if viewModel.notice == .startedOver {
                Text("We couldn't find your previous session, so this is a new one.")
                    .font(.footnote)
            }
            Text("\(progress.current) / \(progress.total)")
            Text(viewModel.question.title).font(.title2)
            if let description = viewModel.question.description {
                Text(description)
            }

            input

            if case .fixAnswer(let message) = viewModel.problem {
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }
            
            if viewModel.problem == .tryAgain {
                Text("Couldn't reach the server. Check your connection and tap Submit again.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            
            Button("Submit") {
                Task { await viewModel.submit() }
            }
            .disabled(viewModel.isSubmitting)
        }
        .padding()
        .onChange(of: numberText) { _, newText in
            viewModel.answer = Double(newText).map(Answer.number)
        }
    }

    @ViewBuilder
    private var input: some View {
        switch viewModel.question.kind {
        case .singleChoice:
            ForEach(viewModel.question.options, id: \.id) { option in
                Button(option.title) { viewModel.answer = .single(option.id) }
            }
        case .multipleChoice:
            ForEach(viewModel.question.options, id: \.id) { option in
                Button(option.title) { toggle(option.id) }
            }
        case .number:
            TextField("Number", text: $numberText)
                .keyboardType(.decimalPad)
                .onChange(of: numberText) { _, text in
                    viewModel.answer = Double(text).map { .number($0) }
                }
        case .unsupported(let type):
            Text("This question type (\(type)) isn't supported.")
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
}
