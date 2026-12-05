import SwiftUI
import FinancialHealthCheckerPresentation

@main
struct FinancialHealthCheckerApp: App {
    @State private var coordinator = AppComposition.makeCoordinator()

    var body: some Scene {
        WindowGroup {
            FinancialHealthCheckRootView(coordinator: coordinator)
        }
    }
}
