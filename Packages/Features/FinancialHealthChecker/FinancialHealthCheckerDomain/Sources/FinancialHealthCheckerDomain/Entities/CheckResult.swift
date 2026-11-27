public struct CheckResult {
    public let score: Int
    public let category: Category
    
    public init(score: Int, category: Category) {
        self.score = score
        self.category = category
    }
}

// MARK: - Category

extension CheckResult {
    public enum Category {
        case poor
        case fair
        case good
        case excellent
    }
}
