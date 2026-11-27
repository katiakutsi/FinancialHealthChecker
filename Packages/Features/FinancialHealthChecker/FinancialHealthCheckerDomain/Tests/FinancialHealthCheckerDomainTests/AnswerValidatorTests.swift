import Testing
@testable import FinancialHealthCheckerDomain

@Test func nilAnswerIsRequired() {
    let question = Question.numberStub()
    let issue = AnswerValidator.validate(nil, for: question)
    
    #expect(issue == .required)
}


@Test func emptySingleIdIsRequired() {
    let question = Question.singleChoiceStub()
    
    let issue = AnswerValidator.validate(.single(""), for: question)
    
    #expect(issue == .required)
}

@Test func chosenSingleOptionPasses() {
    let question = Question.singleChoiceStub()
    let issue = AnswerValidator.validate(.single("very_stable"), for: question)
    
    #expect(issue == nil)
}

@Test func emptySelectionOnRequiredQuestionIsRequired() {
    let question = Question.multipleChoiceStub(.init(isRequired: true))
    let issue = AnswerValidator.validate(.multiple([]), for: question)
    
    #expect(issue == .required)
}

@Test func oneSelectionBelowMinimumIsTooFew() {
    let question = Question.multipleChoiceStub(.init(isRequired: true, minSelections: 2))
    let issue = AnswerValidator.validate(.multiple(["retirement"]), for: question)
    
    #expect(issue == .tooFewSelections(2))
}

@Test func selectionsAboveMaximumAreTooMany() {
    let question = Question.multipleChoiceStub(.init(isRequired: true, maxSelections: 3))
    let issue = AnswerValidator.validate(
        .multiple(["retirement", "home", "financial_independence", "education"]),
        for: question
    )
    
    #expect(issue == .tooManySelections(3))
}

@Test func selectionCountAtMinimumPasses() {
    let question = Question.multipleChoiceStub(.init(isRequired: true, minSelections: 2, maxSelections: 3))
    let issue = AnswerValidator.validate(
        .multiple(["retirement", "home"]),
        for: question
    )
    
    #expect(issue == nil)
}

@Test func numberBelowMinimumIsBelowMin() {
    let question = Question.numberStub()
    let issue = AnswerValidator.validate(.number(-1), for: question)
    
    #expect(issue == .belowMin(.zero))
}

@Test func numberAboveMaximumIsAboveMax() {
    let question = Question.numberStub()
    let issue = AnswerValidator.validate(.number(101), for: question)
    
    #expect(issue == .aboveMax(100))
}

@Test func numberEqualToMinimumPasses() {
    let issue = AnswerValidator.validate(.number(0), for: Question.numberStub())
    #expect(issue == nil)
}
