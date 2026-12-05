import Foundation
import Networking

final class FakeHTTPClient: HTTPClient, @unchecked Sendable {
    var outcome: Outcome = .reply(HTTPResponse(statusCode: 200, body: Data()))
    private(set) var lastRequest: URLRequest?
    
    func send(_ request: URLRequest) async throws -> HTTPResponse {
        lastRequest = request
        switch outcome {
        case .reply(let response):
            return response
        case .noReply(let error):
            throw error
        }
    }
}

extension FakeHTTPClient {
    enum Outcome {
        case reply(HTTPResponse)
        case noReply(any Error)
    }
}
