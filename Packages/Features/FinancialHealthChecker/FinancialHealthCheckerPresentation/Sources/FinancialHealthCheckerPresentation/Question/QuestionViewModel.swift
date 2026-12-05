import Observation
import FinancialHealthCheckerDomain
import Combine

@MainActor
@Observable
public final class QuestionViewModel {
    public let question: Question
    public var answer: Answer? {
        didSet {
            if case .fixAnswer = problem { problem = nil }
        }
    }
    public private(set) var isSubmitting = false
    public private(set) var problem: SubmitProblem?
    public let notice: QuestionNotice?
    
    private let useCase: SubmitAnswerUseCase
    
    private let snapshotSubject = PassthroughSubject<SessionSnapshot, Never>()
    public var snapshotPublisher: AnyPublisher<SessionSnapshot, Never> {
        snapshotSubject.eraseToAnyPublisher()
    }
    
    private let sessionGoneSubject = PassthroughSubject<Void, Never>()
    public var sessionGonePublisher: AnyPublisher<Void, Never> {
        sessionGoneSubject.eraseToAnyPublisher()
    }
    
    public var canSubmit: Bool {
        guard !isSubmitting, answer != nil else { return false }
        if case .fixAnswer = problem { return false }
        return true
    }

    public init(
        question: Question,
        useCase: SubmitAnswerUseCase,
        notice: QuestionNotice? = nil
    ) {
        self.question = question
        self.useCase = useCase
        self.notice = notice
    }
    
    public func submit() async {
        guard !isSubmitting, let answer else { return }
        isSubmitting = true
        defer { isSubmitting = false }
        problem = nil
        do {
            let snapshot = try await useCase.submit(
                questionId: question.id,
                answer: answer
            )
            snapshotSubject.send(snapshot)
        } catch FinancialHealthCheckError.validation(_, let message) {
            problem = .fixAnswer(message: message)
        } catch FinancialHealthCheckError.noSession {
            sessionGoneSubject.send()
        } catch {
            problem = .tryAgain
        }
    }
}
