import FinancialHealthCheckerDomain

extension ResultDTO {
    func toEntity() throws -> CheckResult {
        let domainCategory: CheckResult.Category
        switch category {
        case "poor":
            domainCategory = .poor
        case "fair":
            domainCategory = .fair
        case "good":
            domainCategory = .good
        case "excellent":
            domainCategory = .excellent
        default:
            throw FinancialHealthCheckError.unexpected
        }
        return CheckResult(score: score, category: domainCategory)
    }
}
