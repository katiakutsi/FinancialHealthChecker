import FinancialHealthCheckerDomain

extension OptionDTO {
    func toEntity() -> Question.Option {
        Question.Option(id: id, title: title)
    }
}
