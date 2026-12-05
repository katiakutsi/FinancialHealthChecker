import SwiftUI
import DesignSystem

struct IntroView: View {
    let viewModel: IntroViewModel

    var body: some View {
        VStack(spacing: PSpacing.xxLarge) {
            Spacer(minLength: 0)

            HeroIcon(icon: .trendingUp)

            VStack(spacing: PSpacing.small) {
                Text("How healthy are your finances?")
                    .pFont(.headingMd).foregroundStyle(PColor.textPrimary)
                Text("5 questions, 2 minutes.")
                    .pFont(.bodyLg).foregroundStyle(PColor.textSecondary)
            }
            .multilineTextAlignment(.center)

            Spacer(minLength: 0)
            
            VStack(spacing: PSpacing.medium) {
                if viewModel.notice == .sessionExpired {
                    Text("We couldn't find your previous session, so you'll need to start again.")
                        .pFont(.bodySm).foregroundStyle(PColor.textSecondary)
                }
                if viewModel.problem == .tryAgain {
                    Text("Couldn't reach the server. Check your connection and try again.")
                        .pFont(.bodySm).foregroundStyle(PColor.error)
                }

                PButton(
                    title: viewModel.hasSavedSession ? "Resume" : "Start",
                    trailingIcon: .arrowRight,
                    isLoading: viewModel.isLoading
                ) {
                    Task { await viewModel.start() }
                }
                .disabled(viewModel.isLoading)
            }
            .multilineTextAlignment(.center)
        }
        .padding(PSpacing.xxLarge)
        .background(PColor.background)
    }
}
