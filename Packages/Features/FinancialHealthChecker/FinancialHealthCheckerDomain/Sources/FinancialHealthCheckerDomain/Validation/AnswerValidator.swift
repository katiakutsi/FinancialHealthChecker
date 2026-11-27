public enum AnswerValidationIssue: Equatable {
    case required
    case belowMin(Double)
    case aboveMax(Double)
    case tooFewSelections(Int)
    case tooManySelections(Int)
}

public enum AnswerValidator {
    public static func validate(_ answer: Answer?, for question: Question) -> AnswerValidationIssue? {
        let rules = question.validation
        guard let answer else { return .required }
        
        switch answer {
        case .single(let id):
            return id.isEmpty ? .required : nil
        case .multiple(let ids):
            if rules.isRequired && ids.isEmpty { return .required }
            if let min = rules.minSelections, ids.count < min {
                return .tooFewSelections(min)
            }
            if let max = rules.maxSelections, ids.count > max {
                return .tooManySelections(max)
            }
            return nil
        case .number(let value):
            if let min = rules.min, value < min {
                return .belowMin(min)
            }
            if let max = rules.max, value > max {
                return .aboveMax(max)
            }
            return nil
        }
    }
}
