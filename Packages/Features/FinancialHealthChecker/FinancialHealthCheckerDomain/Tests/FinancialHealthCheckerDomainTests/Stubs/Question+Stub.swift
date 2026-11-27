@testable import FinancialHealthCheckerDomain

extension Question {
    static func singleChoiceStub(_ validation: Validation = .init(isRequired: true)) -> Question {
        .init(
            id: "income_stability",
            title: "How predictable is your income?",
            kind: .singleChoice,
            validation: validation
        )
    }
    
    static func numberStub(_ validation: Validation = .init(min: 0, max: 100)) -> Question {
        .init(
            id: "monthly_savings",
            title: "Savings",
            kind: .number,
            validation: validation
        )
    }
    
    static func multipleChoiceStub(_ validation: Validation) -> Question {
        .init(
            id: "investment_goals",
            title: "What are you investing for?",
            kind: .multipleChoice,
            validation: validation
        )
    }
}
