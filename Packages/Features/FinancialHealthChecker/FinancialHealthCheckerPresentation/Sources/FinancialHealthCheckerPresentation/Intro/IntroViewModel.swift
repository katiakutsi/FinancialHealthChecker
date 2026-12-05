import Combine
import Observation
import FinancialHealthCheckerDomain

@MainActor
@Observable
public final class IntroViewModel {
    public private(set) var hasSavedSession: Bool
    public private(set) var isLoading = false
    public private(set) var error: FinancialHealthCheckError?
    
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
        error = nil
        do {
            let outcome = try await useCase.execute()
            outcomeSubject.send(outcome)
        } catch let failure as FinancialHealthCheckError {
            error = failure
        } catch {
            self.error = .unexpected
        }
    }
    
    public func refresh() {
        hasSavedSession = useCase.hasSavedSession
    }
}
