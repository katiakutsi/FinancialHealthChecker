public struct CheckResult: Sendable {
    public let score: Int
    public let category: Category
    
    public init(score: Int, category: Category) {
        self.score = score
        self.category = category
    }
}

// MARK: - Category

extension CheckResult {
    public enum Category: Sendable {
        case poor
        case fair
        case good
        case excellent
    }
}
