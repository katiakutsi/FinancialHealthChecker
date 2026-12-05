import SwiftUI

extension FinancialHealthCheckCoordinator {
    func makeRootView() -> some View {
        IntroView(viewModel: introViewModel)
    }

    @ViewBuilder
    func makeView(for route: Route) -> some View {
        switch route {
        case .question(let question, let progress):
            if let viewModel = questionViewModel {
                QuestionView(viewModel: viewModel, progress: progress)
                    .id(question.id)
            }
        case .result:
            if let viewModel = resultViewModel {
                ResultView(viewModel: viewModel)
            }
        }
    }
}
