public enum SessionSnapshot {
    case inProgress(Question, QuestionProgress)
    case completed(CheckResult)
}
