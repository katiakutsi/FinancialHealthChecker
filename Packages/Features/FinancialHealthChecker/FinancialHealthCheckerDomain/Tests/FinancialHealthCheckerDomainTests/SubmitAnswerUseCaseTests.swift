import Foundation
import Testing
@testable import FinancialHealthCheckerDomain

struct SubmitAnswerUseCaseTests {
    let sut: DefaultSubmitAnswerUseCase
    let id = UUID()
    let store = InMemorySessionIdStore()
    let repository = FakeFinancialHealthCheckRepository()
    
    let inProgress = SessionSnapshot.inProgress(
        .singleChoiceStub(),
        QuestionProgress(
            current: 3,
            total: 5
        )
    )
    let completed = SessionSnapshot.completed(
        .init(
            score: 78,
            category: .good
        )
    )
    
    init() {
        store.id = id
        sut = DefaultSubmitAnswerUseCase(repository: repository, idStore: store)
    }
    
    @Test func inProgressReplyKeepsId() async throws{
        // Given
        repository.submitResult = .success(inProgress)
        
        // When
        _ = try await sut.submit(questionId: "q3", answer: .single("a"))
        
        // Then
        #expect(repository.lastSubmittedId == id)
        #expect(store.load() == id)
    }
    
    @Test func completedReplyClearsId() async throws {
        // Given
        repository.submitResult = .success(completed)
        
        // When
        _ = try await sut.submit(questionId: "q5", answer: .number(10))
        
        // Then
        #expect(store.load() == nil)
    }
    
    @Test func outOfDateResyncsWithSameId() async throws {
        // Given
        repository.submitResult = .failure(FinancialHealthCheckError.outOfDate)
        repository.startResults = [.success(inProgress)]
        
        // When
        _ = try await sut.submit(questionId: "q3", answer: .single("a"))
        
        // Then
        #expect(repository.lastSubmittedId == id)
        #expect(repository.lastStartedId == id)
        #expect(store.load() == id)
    }
    
    @Test func noSessionClearsIdAndRethrows() async throws {
        repository.submitResult = .failure(FinancialHealthCheckError.noSession)
        
        await #expect(throws: FinancialHealthCheckError.noSession) {
            try await sut.submit(questionId: "q3", answer: .single("a"))
        }
        
        #expect(store.load() == nil)
    }
}
