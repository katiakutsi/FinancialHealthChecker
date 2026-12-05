import Observation
import FinancialHealthCheckerDomain
import Combine

@MainActor
@Observable
public final class QuestionViewModel {
    public let question: Question
    public var answer: Answer?
    public private(set) var isSubmitting = false
    public private(set) var error: FinancialHealthCheckError?

    private let useCase: SubmitAnswerUseCase
    private let snapshotSubject = PassthroughSubject<SessionSnapshot, Never>()
    public var snapshotPublisher: AnyPublisher<SessionSnapshot, Never> {
        snapshotSubject.eraseToAnyPublisher()
    }

    public init(
        question: Question,
        useCase: SubmitAnswerUseCase,
    ) {
        self.question = question
        self.useCase = useCase
    }
    
    public func submit() async {
        guard !isSubmitting, let answer else { return }
        isSubmitting = true
        defer { isSubmitting = false }
        error = nil
        do {
            let snapshot = try await useCase.submit(
                questionId: question.id,
                answer: answer
            )
            snapshotSubject.send(snapshot)
        } catch let failure as FinancialHealthCheckError {
            error = failure
        } catch {
            self.error = .unexpected
        }
    }
}
