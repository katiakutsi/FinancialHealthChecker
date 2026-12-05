import FinancialHealthCheckerDomain

enum Route: Hashable {
    case question(Question, QuestionProgress)
    case result(CheckResult)
}
