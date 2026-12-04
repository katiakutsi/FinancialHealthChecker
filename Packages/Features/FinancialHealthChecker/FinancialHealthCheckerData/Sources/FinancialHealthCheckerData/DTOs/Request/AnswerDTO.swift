import FinancialHealthCheckerDomain

struct AnswerDTO: Encodable {
    let answer: Answer
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch answer {
        case .single(let optionId):
            try container.encode(optionId)
        case .multiple(let optionIds):
            try container.encode(optionIds)
        case .number(let value):
            try container.encode(value)
        }
    }
}
