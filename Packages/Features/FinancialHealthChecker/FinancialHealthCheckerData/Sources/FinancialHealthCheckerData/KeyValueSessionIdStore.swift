import Foundation
import FinancialHealthCheckerDomain
import Storage

public struct KeyValueSessionIdStore: SessionIdStore {
    private let store: KeyValueStore
    private let key = "sessionId"
    
    public init(store: KeyValueStore) {
        self.store = store
    }
    
    public func load() -> UUID? {
        guard let text = store.string(for: key) else { return nil }
        return UUID(uuidString: text)
    }
    
    public func save(_ id: UUID) {
        store.set(id.uuidString, for: key)
    }
    
    public func clear() {
        store.removeValue(for: key)
    }
}
