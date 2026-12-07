import Combine
import FinancialHealthCheckerDomain

@MainActor
public final class ResultViewModel {
    public let result: CheckResult
    
    private let finishSubject = PassthroughSubject<Void, Never>()
    public var finishPublisher: AnyPublisher<Void, Never> {
        finishSubject.eraseToAnyPublisher()
    }
    private let retakeSubject = PassthroughSubject<Void, Never>()
    public var retakePublisher: AnyPublisher<Void, Never> {
        retakeSubject.eraseToAnyPublisher()
    }

    public var scoreText: String {
        "\(result.score)"
    }
    
    public var progress: Double {
        Double(result.score) / 100
    }
    
    public var categoryTitle: String {
        switch result.category {
        case .excellent:
            String(localized: .excellentTitle)
        case .good:
            String(localized: .goodTitle)
        case .fair:
            String(localized: .fairTitle)
        case .poor:
            String(localized: .poorTitle)
        }
    }

    public var categoryMessage: String {
        switch result.category {
        case .excellent:
            String(localized: .excellentMessage)
        case .good:
            String(localized: .goodMessage)
        case .fair:
            String(localized: .fairMessage)
        case .poor:
            String(localized: .poorMessage)
        }
    }
    
    public init(result: CheckResult) {
        self.result = result
    }
    
    public func finish() {
        finishSubject.send()
    }
    
    public func retake() {
        retakeSubject.send()
    }
}
