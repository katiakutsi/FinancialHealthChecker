import Testing
import FinancialHealthCheckerDomain
import FinancialHealthCheckerPresentation

@MainActor
struct ResultViewModelTests {
    @Test func progressIsScoreDividedBy100() {
        let sut = ResultViewModel(result: CheckResult(score: 80, category: .good))
        #expect(sut.progress == 0.8)
        #expect(sut.scoreText == "80")
    }
}
