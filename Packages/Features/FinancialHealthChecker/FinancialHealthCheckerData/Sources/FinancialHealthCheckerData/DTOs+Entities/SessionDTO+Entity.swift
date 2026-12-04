import FinancialHealthCheckerDomain

extension SessionDTO {
    func toEntity() throws -> SessionSnapshot {
        switch status {
        case "in_progress":
            guard let question else { throw FinancialHealthCheckError.unexpected }
            return .inProgress(question.toEntity(), progress.toEntity())
        case "completed":
            guard let result else { throw FinancialHealthCheckError.unexpected }
            return .completed(try result.toEntity())
        default:
            throw FinancialHealthCheckError.unexpected
        }
    }
}
