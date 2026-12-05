import Combine
import FinancialHealthCheckerDomain

@MainActor
public final class ResultViewModel {
    public let result: CheckResult
    private let restartSubject = PassthroughSubject<Void, Never>()
    public var restartPublisher: AnyPublisher<Void, Never> {
        restartSubject.eraseToAnyPublisher()
    }
    
    public var scoreText: String {
        "\(result.score)"
    }
    
    public var progress: Double {
        Double(result.score) / 100
    }
    
    public var categoryTitle: String {
        switch result.category {
        case .poor: "Poor"
        case .fair: "Fair"
        case .good: "Good"
        case .excellent: "Excellent"
        }
    }
    
    public init(result: CheckResult) {
        self.result = result
    }
    
    public func restart() {
        restartSubject.send()
    }
}
