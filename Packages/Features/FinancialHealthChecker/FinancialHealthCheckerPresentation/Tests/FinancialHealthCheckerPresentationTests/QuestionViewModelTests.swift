import Testing
import FinancialHealthCheckerDomain
import FinancialHealthCheckerPresentation

@MainActor
struct QuestionViewModelTests {
    let useCase = FakeSubmitAnswerUseCase()
    let sut: QuestionViewModel

    init() {
        let question = Question(
            id: "q1",
            title: "Pick one",
            kind: .singleChoice,
            options: [Question.Option(id: "a", title: "A")],
            validation: Question.Validation(isRequired: true)
        )
        sut = QuestionViewModel(question: question, useCase: useCase)
        sut.answer = .single("a")
    }

    @Test func secondTapWhileWaitingIsIgnored() async {
        // Given
        useCase.result = .success(.completed(CheckResult(score: 80, category: .good)))
        useCase.viewModel = sut

        // When
        await sut.submit()

        // Then
        #expect(useCase.callCount == 1)
        #expect(sut.isSubmitting == false)
    }
    
    @Test func failedSubmitShowsErrorAndAllowsRetry() async {
        // Given
        let rejection = FinancialHealthCheckError.validation(field: "q1", message: "Too low")
        useCase.result = .failure(rejection)

        // When
        await sut.submit()

        // Then
        #expect(sut.problem == .fixAnswer(message: "Too low"))
        #expect(sut.isSubmitting == false)
        #expect(sut.answer != nil)
    }
}
