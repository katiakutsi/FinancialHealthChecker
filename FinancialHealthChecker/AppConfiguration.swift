import Foundation

enum AppConfiguration {
    static let apiBaseURL: URL = {
        guard let url = URL(string: "https://api.peakers.workers.dev") else {
            fatalError("Invalid API base URL")
        }
        return url
    }()
}
