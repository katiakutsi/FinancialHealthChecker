import Foundation
@testable import FinancialHealthCheckerDomain

final class InMemorySessionIdStore: SessionIdStore, @unchecked Sendable {
    var id: UUID?
    
    init(id: UUID? = nil) {
        self.id = id
    }
    
    func load() -> UUID? {
        id
    }
    
    func save(_ id: UUID) {
        self.id = id
    }
    
    func clear() {
        id = nil
    }
}
