public enum Answer: Sendable {
    case single(String)
    case multiple([String])
    case number(Double)
}
