import Testing
import Foundation
@testable import FinancialHealthCheckerDomain

struct StartOrResumeSessionUseCaseTests {
    let sut: DefaultStartOrResumeSessionUseCase
    let store = InMemorySessionIdStore()
    let repository = FakeFinancialHealthCheckRepository()
    
    let inProgress = SessionSnapshot.inProgress(
        .singleChoiceStub(),
        QuestionProgress(current: 1, total: 5)
    )
    let completed = SessionSnapshot.completed(
        .init(
            score: 78,
            category: .good
        )
    )
    
    init() {
        self.sut = DefaultStartOrResumeSessionUseCase(repository: repository, idStore: store)
        repository.watchedStore = store
    }
    
    @Test func noStoredIdSavesNewIdBeforeCalling() async throws {
        // Given
        store.id = nil
        repository.startResults = [.success(inProgress)]
        
        // When
        let outcome = try await sut.execute()
        
        // Then
        #expect(!outcome.startedFresh)
        #expect(repository.lastStartedId != nil)
        #expect(repository.storedIdAtLastStart == repository.lastStartedId)
    }
    
    @Test func storedIdIsResumedWithSameId() async throws {
        // Given
        let oldId = UUID()
        store.id = oldId
        repository.startResults = [.success(inProgress)]
        
        // When
        let outcome = try await sut.execute()
        
        // Then
        #expect(!outcome.startedFresh)
        #expect(repository.lastStartedId == oldId)
        #expect(store.load() == oldId)
    }
    
    
    @Test func resumedCompletedSessionClearsId() async throws {
        // Given
        store.id = UUID()
        repository.startResults = [.success(completed)]
        
        // When
        _ = try await sut.execute()
        
        // Then
        #expect(store.load() == nil)
    }
    
    @Test func storedIdWithNoSessionStartsFresh() async throws {
        // Given
        let oldId = UUID()
        store.id = oldId
        repository.startResults = [
            .failure(FinancialHealthCheckError.noSession),
            .success(inProgress)
        ]

        // When
        let outcome = try await sut.execute()

        // Then
        #expect(outcome.startedFresh)
        #expect(repository.lastStartedId != oldId)
        #expect(repository.lastStartedId == store.load())
    }
}
