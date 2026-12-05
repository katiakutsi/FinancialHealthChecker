import Foundation

public protocol SessionIdStore: Sendable {
    func load() -> UUID?
    func save(_ id: UUID)
    func clear()
}

extension SessionIdStore {
    func clearIfCompleted(_ snapshot: SessionSnapshot) -> SessionSnapshot {
        if case .completed = snapshot { clear() }
        return snapshot
    }
}
