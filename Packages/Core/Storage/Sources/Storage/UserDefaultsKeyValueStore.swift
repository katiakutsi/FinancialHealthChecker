import Foundation

public struct UserDefaultsKeyValueStore: KeyValueStore {
    // UserDefaults is documented as thread-safe but isn't marked Sendable in the SDK.
    nonisolated(unsafe)  private let defaults: UserDefaults
    
    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }
    
    public func string(for key: String) -> String? {
        defaults.string(forKey: key)
    }
    
    public func set(_ value: String, for key: String) {
        defaults.set(value, forKey: key)
    }
    
    public func removeValue(for key: String) {
        defaults.removeObject(forKey: key)
    }
}
