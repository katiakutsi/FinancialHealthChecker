import Foundation

public protocol FinancialHealthCheckRepository {
    func startOrResume(sessionId: UUID) async throws -> SessionSnapshot
    func submit(sessionId: UUID, questionId: String, answer: Answer) async throws -> SessionSnapshot
}
