import Foundation
@testable import FinancialHealthCheckerDomain

final class FakeFinancialHealthCheckRepository: FinancialHealthCheckRepository, @unchecked Sendable {
    // What the "server" answers. The test sets these
    var startResults: [Result<SessionSnapshot, Error>] = []
    var submitResult: Result<SessionSnapshot, Error> = .failure(FinancialHealthCheckError.unexpected)
    
    // What the use case asked. The test reads these
    private(set) var lastStartedId: UUID?
    private(set) var lastSubmittedId: UUID?
    
    private(set) var storedIdAtLastStart: UUID?
    var watchedStore: SessionIdStore?
    
    func startOrResume(sessionId: UUID) async throws -> SessionSnapshot {
        lastStartedId = sessionId
        storedIdAtLastStart = watchedStore?.load()
        return try startResults.removeFirst().get()
    }
    
    func submit(sessionId: UUID, questionId: String, answer: Answer) async throws -> SessionSnapshot {
        lastSubmittedId = sessionId
        return try submitResult.get()
    }
}
