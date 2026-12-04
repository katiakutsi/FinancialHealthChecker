import FinancialHealthCheckerDomain

extension ProgressDTO {
    func toEntity() -> QuestionProgress {
        QuestionProgress(current: current, total: total)
    }
}
