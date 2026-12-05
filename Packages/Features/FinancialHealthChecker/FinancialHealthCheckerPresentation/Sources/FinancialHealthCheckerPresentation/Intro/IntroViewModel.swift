import Combine
import Observation
import FinancialHealthCheckerDomain

@MainActor
@Observable
public final class IntroViewModel {
    public private(set) var hasSavedSession: Bool
    public private(set) var isLoading = false
    public private(set) var problem: IntroProblem?
    public private(set) var notice: IntroNotice?

    private let useCase: StartOrResumeSessionUseCase
    private let outcomeSubject = PassthroughSubject<StartOutcome, Never>()
    public var outcomePublisher: AnyPublisher<StartOutcome, Never> {
        outcomeSubject.eraseToAnyPublisher()
    }
    
    public init(useCase: StartOrResumeSessionUseCase) {
        self.useCase = useCase
        self.hasSavedSession = useCase.hasSavedSession
    }
    
    public func start() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        problem = nil
        notice = nil
        do {
            let outcome = try await useCase.execute()
            outcomeSubject.send(outcome)
        } catch {
            problem = .tryAgain
        }
    }
    
    public func refresh() {
        hasSavedSession = useCase.hasSavedSession
    }
    
    func showSessionExpired() {
        notice = .sessionExpired
    }
}
