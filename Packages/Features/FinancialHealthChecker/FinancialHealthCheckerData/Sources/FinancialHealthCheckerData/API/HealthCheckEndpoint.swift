import Foundation
import Networking

enum HealthCheckEndpoint {
    case session(UUID)
    case submission(UUID)
    
    var method: HTTPMethod {
        switch self {
        case .session, .submission:
            .post
        }
    }
    
    var path: String {
        switch self {
        case .session(let id):
            "health-check/v1/sessions/\(id.uuidString.lowercased())"
        case .submission(let id):
            "health-check/v1/sessions/\(id.uuidString.lowercased())/submission"
        }
    }
}
