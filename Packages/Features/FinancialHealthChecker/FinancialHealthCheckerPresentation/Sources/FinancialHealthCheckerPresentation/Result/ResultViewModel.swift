import Combine
import FinancialHealthCheckerDomain

@MainActor
public final class ResultViewModel {
    public let result: CheckResult
    private let finishSubject = PassthroughSubject<Void, Never>()
    private let retakeSubject = PassthroughSubject<Void, Never>()
    public var finishPublisher: AnyPublisher<Void, Never> { finishSubject.eraseToAnyPublisher() }
    public var retakePublisher: AnyPublisher<Void, Never> { retakeSubject.eraseToAnyPublisher() }

    public func finish() { finishSubject.send() }
    public func retake() { retakeSubject.send() }
    
    public var scoreText: String {
        "\(result.score)"
    }
    
    public var progress: Double {
        Double(result.score) / 100
    }
    
    public var categoryTitle: String {
        switch result.category {
        case .excellent: "Excellent shape"
        case .good:      "Solid ground"
        case .fair:      "Making progress"
        case .poor:      "Just starting out"
        }
    }

    public var categoryMessage: String {
        switch result.category {
        case .excellent: "Strong savings, low debt, solid planning."
        case .good:      "Good habits, small gains still available."
        case .fair:      "Good start, some gaps worth closing."
        case .poor:      "Small steps now go a long way."
        }
    }

    public init(result: CheckResult) {
        self.result = result
    }
}
