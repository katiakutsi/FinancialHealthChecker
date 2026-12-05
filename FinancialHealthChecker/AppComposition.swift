import Networking
import Storage
import FinancialHealthCheckerDomain
import FinancialHealthCheckerData
import FinancialHealthCheckerPresentation

@MainActor
enum AppComposition {
    static func makeCoordinator() -> FinancialHealthCheckCoordinator {
        guard let baseUrl = AppConfiguration.apiBaseURL else {
            fatalError("Invalid API base URL")
        }
        let client = JSONClient(
            httpClient: URLSessionHTTPClient(),
            baseURL: baseUrl
        )
        let repository = DefaultFinancialHealthCheckRepository(client: client)
        let idStore = KeyValueSessionIdStore(store: UserDefaultsKeyValueStore())

        let startUseCase = DefaultStartOrResumeSessionUseCase(repository: repository, idStore: idStore)
        let submitUseCase = DefaultSubmitAnswerUseCase(repository: repository, idStore: idStore)

        return FinancialHealthCheckCoordinator(
            startUseCase: startUseCase,
            submitUseCase: submitUseCase
        )
    }
}
