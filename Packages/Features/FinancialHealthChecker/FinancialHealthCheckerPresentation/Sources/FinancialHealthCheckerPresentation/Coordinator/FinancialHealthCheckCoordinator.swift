import Combine
import Observation
import FinancialHealthCheckerDomain

@MainActor
@Observable
public final class FinancialHealthCheckCoordinator {
    var path: [Route] = [] {
        didSet {
            if path.isEmpty { introViewModel.refresh() }
        }
    }
    
    let introViewModel: IntroViewModel
    private(set) var questionViewModel: QuestionViewModel?
    private(set) var resultViewModel: ResultViewModel?

    private let submitUseCase: SubmitAnswerUseCase
    private var cancellables = Set<AnyCancellable>()

    public init(
        startUseCase: StartOrResumeSessionUseCase,
        submitUseCase: SubmitAnswerUseCase
    ) {
        self.submitUseCase = submitUseCase
        
        introViewModel = IntroViewModel(useCase: startUseCase)
        introViewModel.outcomePublisher
            .sink { [weak self] outcome in
                self?.show(outcome.snapshot, notice: outcome.startedFresh ? .startedOver : nil)
            }
            .store(in: &cancellables)
    }

    private func show(_ snapshot: SessionSnapshot, notice: QuestionNotice? = nil) {
        switch snapshot {
        case .inProgress(let question, let progress):
            questionViewModel = makeQuestionViewModel(for: question, notice: notice)
            path = [.question(question, progress)]
        case .completed(let result):
            resultViewModel = makeResultViewModel(for: result)
            path = [.result(result)]
        }
    }

    private func restart() {
        path = []
    }

    private func makeQuestionViewModel(for question: Question, notice: QuestionNotice?) -> QuestionViewModel {
        let viewModel = QuestionViewModel(question: question, useCase: submitUseCase, notice: notice)
        viewModel.snapshotPublisher
            .sink { [weak self] snapshot in
                self?.show(snapshot)
            }
            .store(in: &cancellables)
        
        viewModel.sessionGonePublisher
            .sink { [weak self] in
                self?.introViewModel.showSessionExpired()
                self?.restart()
            }
            .store(in: &cancellables)
    
        return viewModel
    }

    private func makeResultViewModel(for result: CheckResult) -> ResultViewModel {
        let viewModel = ResultViewModel(result: result)
        viewModel.restartPublisher
            .sink { [weak self] _ in
                self?.restart()
            }
            .store(in: &cancellables)
        return viewModel
    }
}
