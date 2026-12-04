import FinancialHealthCheckerDomain

extension ValidationDTO {
    func toEntity() -> Question.Validation {
        Question.Validation(
            isRequired: required ?? false,
            min: min,
            max: max,
            minSelections: minSelections,
            maxSelections: maxSelections
        )
    }
}
