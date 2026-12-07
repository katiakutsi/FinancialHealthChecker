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
    
    public var fixAnswerMessage: String? {
        if case .fixAnswer(let message) = problem {
            return message
        }
        return nil
    }

    public func isSelected(_ id: String) -> Bool {
        switch answer {
        case .single(let selected):
            selected == id
        case .multiple(let selected):
            selected.contains(id)
        default:
            false
        }
    }

    public func toggle(_ id: String) {
        var ids: [String] = []
        if case .multiple(let current) = answer {
            ids = current
        }
        if let index = ids.firstIndex(of: id) {
            ids.remove(at: index)
        } else {
            ids.append(id)
        }
        answer = ids.isEmpty ? nil : .multiple(ids)
    }
    
    public var numberPlaceholder: String {
        let rules = question.validation
        switch (rules.min, rules.max) {
        case let (min?, max?):
            return "\(min.formatted()) – \(max.formatted())"
        case let (min?, nil):
            return String(localized: .minPlaceholder(min.formatted()))
        case let (nil, max?):
            return String(localized: .maxPlaceholder(max.formatted()))
        case (nil, nil):
            return String(localized: .enterNumber)
        }
    }
}
