import Foundation

public protocol KeyValueStore: Sendable {
    func string(for key: String) -> String?
    func set(_ value: String, for key: String)
    func removeValue(for key: String)
}
