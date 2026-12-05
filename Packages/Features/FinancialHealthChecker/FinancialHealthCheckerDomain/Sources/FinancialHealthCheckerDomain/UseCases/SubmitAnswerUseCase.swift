import Foundation

public protocol SubmitAnswerUseCase: Sendable {
    func submit(questionId: String, answer: Answer) async throws -> SessionSnapshot
}

public final class DefaultSubmitAnswerUseCase: SubmitAnswerUseCase {
    private let repository: FinancialHealthCheckRepository
    private let idStore: SessionIdStore
    
    public init(repository: FinancialHealthCheckRepository, idStore: SessionIdStore) {
        self.repository = repository
        self.idStore = idStore
    }
    
    public func submit(questionId: String, answer: Answer) async throws -> SessionSnapshot {
        guard let id = idStore.load() else {
            throw FinancialHealthCheckError.noSession
        }
        
        do {
            let snapshot = try await repository.submit(sessionId: id, questionId: questionId, answer: answer)
            return idStore.clearIfCompleted(snapshot)
        } catch FinancialHealthCheckError.outOfDate {
            let snapshot = try await repository.startOrResume(sessionId: id)
            return idStore.clearIfCompleted(snapshot)
        } catch FinancialHealthCheckError.noSession {
            idStore.clear()
            throw FinancialHealthCheckError.noSession
        }
    }
}
