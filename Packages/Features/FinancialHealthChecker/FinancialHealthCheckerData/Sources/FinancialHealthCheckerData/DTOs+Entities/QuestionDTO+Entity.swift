import FinancialHealthCheckerDomain

extension QuestionDTO {
    func toEntity() -> Question {
        Question(
            id: id,
            title: title,
            description: description,
            kind: kind,
            options: (options ?? []).map { $0.toEntity() },
            validation: validation?.toEntity() ?? Question.Validation()
        )
    }
    
    private var kind: Question.Kind {
        switch type {
        case "single_choice":
            .singleChoice
        case "multiple_choice":
            .multipleChoice
        case "number":
            .number
        default:
            .unsupported(type)
        }
    }
}
