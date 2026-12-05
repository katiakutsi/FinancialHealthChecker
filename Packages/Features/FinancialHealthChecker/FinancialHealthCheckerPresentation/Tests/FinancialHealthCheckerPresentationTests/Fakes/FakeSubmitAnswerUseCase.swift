import FinancialHealthCheckerDomain
import FinancialHealthCheckerPresentation

final class FakeSubmitAnswerUseCase: SubmitAnswerUseCase, @unchecked Sendable {
    var result: Result<SessionSnapshot, Error> = .failure(FinancialHealthCheckError.unexpected)
    weak var viewModel: QuestionViewModel?
    private(set) var callCount = 0

    func submit(questionId: String, answer: Answer) async throws -> SessionSnapshot {
        callCount += 1
        if callCount == 1 {
            await viewModel?.submit()
        }
        return try result.get()
    }
}
