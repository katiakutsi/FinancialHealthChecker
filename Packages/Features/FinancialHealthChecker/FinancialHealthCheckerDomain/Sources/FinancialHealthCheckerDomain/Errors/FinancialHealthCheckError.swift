public enum FinancialHealthCheckError: Error, Equatable {
    /// Our picture of the session is behind the server's. Resync.
    case outOfDate
    /// The server no longer has this session. Clear the id and start fresh.
    case noSession
    /// The server rejected the answer. Show `message` to the user.
    case validation(field: String?, message: String)
    /// Too many requests. Ask the user to wait.
    case rateLimited
    /// No reply at all (offline, timeout).
    case network
    /// A reply the app can't act on. Show a generic error.
    case unexpected
}
