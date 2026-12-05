import Foundation

public struct JSONClient: Sendable {
    private let httpClient: HTTPClient
    private let baseURL: URL
    
    public init(httpClient: HTTPClient, baseURL: URL) {
        self.httpClient = httpClient
        self.baseURL = baseURL
    }
    
    public func send<Response: Decodable>(
        _ method: HTTPMethod,
        path: String,
        body: (any Encodable)? = nil
    ) async throws -> Response {
        var request = URLRequest(url: baseURL.appending(path: path))
        request.httpMethod = method.rawValue
        
        if let body {
            do {
                request.httpBody = try JSONEncoder().encode(body)
            } catch {
                throw NetworkError.encodingFailed
            }
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        
        let response: HTTPResponse
        
        do {
            response = try await httpClient.send(request)
        } catch {
            throw NetworkError.noReply
        }
        
        guard (200..<300).contains(response.statusCode) else {
            throw NetworkError.badStatus(statusCode: response.statusCode, body: response.body)
        }
        
        do {
            return try JSONDecoder().decode(Response.self, from: response.body)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}
