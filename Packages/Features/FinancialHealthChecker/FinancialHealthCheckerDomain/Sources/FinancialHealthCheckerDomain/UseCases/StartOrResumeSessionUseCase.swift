import Foundation

public struct StartOutcome: Sendable {
    public let snapshot: SessionSnapshot
    public let startedFresh: Bool // user had a session, and it was lost
    
    public init(snapshot: SessionSnapshot, startedFresh: Bool) {
        self.snapshot = snapshot
        self.startedFresh = startedFresh
    }
}

public protocol StartOrResumeSessionUseCase: Sendable {
    var hasSavedSession: Bool { get }
    func execute() async throws -> StartOutcome
}

public final class DefaultStartOrResumeSessionUseCase: StartOrResumeSessionUseCase {
    private let repository: FinancialHealthCheckRepository
    private let idStore: SessionIdStore
    
    public init(repository: FinancialHealthCheckRepository, idStore: SessionIdStore) {
        self.repository = repository
        self.idStore = idStore
    }
    
    public var hasSavedSession: Bool {
        idStore.load() != nil
    }
    
    public func execute() async throws -> StartOutcome {
        guard let storedId = idStore.load() else {
            return StartOutcome(snapshot: try await startNewSession(), startedFresh: false)
        }
        do {
            let snapshot = try await repository.startOrResume(sessionId: storedId)
            return StartOutcome(snapshot: idStore.clearIfCompleted(snapshot), startedFresh: false)
        } catch FinancialHealthCheckError.noSession {
            idStore.clear()
            return StartOutcome(snapshot: try await startNewSession(), startedFresh: true)
        }
    }
    
    private func startNewSession() async throws -> SessionSnapshot {
        let newId = UUID()
        idStore.save(newId)
        let snapshot = try await repository.startOrResume(sessionId: newId)
        return idStore.clearIfCompleted(snapshot)
    }
}
