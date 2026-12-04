import Foundation
import Testing
import FinancialHealthCheckerDomain
import FinancialHealthCheckerData
import Networking

struct DefaultFinancialHealthCheckRepositoryTests {
    let http = FakeHTTPClient()
    let sut: DefaultFinancialHealthCheckRepository
    
    init() {
        sut = DefaultFinancialHealthCheckRepository(
            client: JSONClient(httpClient: http, baseURL: URL(string: "https://example.com")!)
        )
    }
    
    @Test func submitWhen422ThrowsValidationWithFieldAndMessage() async throws {
        http.outcome = .reply(
            HTTPResponse(statusCode: 422, body: try Fixture.data("validation_error"))
        )

        await #expect(
            throws:
                FinancialHealthCheckError.validation(
                    field: "emergency_fund",
                    message: "The maximum value is 36."
                )
        ) {
            try await sut.submit(
                sessionId: UUID(),
                questionId: "emergency_fund",
                answer: .number(40)
            )
        }
    }
    
    @Test func submitWhenTimedOutThrowsNetwork() async throws {
        http.outcome = .noReply(URLError(.timedOut))
        
        await #expect(throws: FinancialHealthCheckError.network) {
            try await sut.submit(
                sessionId: UUID(),
                questionId: "emergency_fund",
                answer: .number(40)
            )
        }
    }
    
    @Test func submitWhen400ThrowsOutOfDate() async throws {
        http.outcome = .reply(
            HTTPResponse(statusCode: 400, body: try Fixture.data("invalid_question_error"))
        )
        
        await #expect(throws: FinancialHealthCheckError.outOfDate) {
            try await sut.submit(
                sessionId: UUID(),
                questionId: "emergency_fund",
                answer: .number(40)
            )
        }
    }
}
