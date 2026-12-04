import Foundation

public enum NetworkError: Error {
    case noReply
    case badStatus(statusCode: Int, body: Data)
    case encodingFailed
    case decodingFailed
}
