import Foundation
import FinancialHealthCheckerDomain
import Networking

public struct DefaultFinancialHealthCheckRepository: FinancialHealthCheckRepository {
    private let client: JSONClient
    
    public init(client: JSONClient) {
        self.client = client
    }
    
    public func startOrResume(sessionId: UUID) async throws -> SessionSnapshot {
        let endpoint = HealthCheckEndpoint.session(sessionId)
        do {
            let dto: SessionDTO = try await client.send(endpoint.method, path: endpoint.path)
            return try dto.toEntity()
        } catch let error as NetworkError {
            throw ErrorMapper.map(error)
        }
    }
    
    public func submit(
        sessionId: UUID,
        questionId: String,
        answer: FinancialHealthCheckerDomain.Answer
    ) async throws -> SessionSnapshot {
        let endpoint = HealthCheckEndpoint.submission(sessionId)
        let body = SubmitRequestDTO(questionId: questionId, answer: AnswerDTO(answer: answer))
        do {
            let dto: SessionDTO = try await client.send(
                endpoint.method,
                path: endpoint.path,
                body: body
            )
            return try dto.toEntity()
        } catch let error as NetworkError {
            throw ErrorMapper.map(error)
        }
    }
}
