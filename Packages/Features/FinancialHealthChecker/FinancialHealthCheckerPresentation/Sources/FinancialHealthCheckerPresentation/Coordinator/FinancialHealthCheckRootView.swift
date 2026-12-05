import SwiftUI
import DesignSystem

public struct FinancialHealthCheckRootView: View {
    @Bindable var coordinator: FinancialHealthCheckCoordinator

    public init(coordinator: FinancialHealthCheckCoordinator) {
        self.coordinator = coordinator
    }

    public var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.makeRootView()
                .navigationDestination(for: Route.self) { route in
                    coordinator.makeView(for: route)
                }
        }
        .tint(PColor.textPrimary)
    }
}
