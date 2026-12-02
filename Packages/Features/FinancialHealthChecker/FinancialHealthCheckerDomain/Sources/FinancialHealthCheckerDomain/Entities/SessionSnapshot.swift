public enum SessionSnapshot: Sendable {
    case inProgress(Question, QuestionProgress)
    case completed(CheckResult)
}
