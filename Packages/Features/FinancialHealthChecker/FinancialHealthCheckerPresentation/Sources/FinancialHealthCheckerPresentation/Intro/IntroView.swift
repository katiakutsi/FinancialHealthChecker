import SwiftUI
import DesignSystem

struct IntroView: View {
    let viewModel: IntroViewModel

    var body: some View {
        VStack(spacing: PSpacing.xxLarge) {
            Spacer(minLength: 0)

            HeroIcon(icon: .trendingUp)

            VStack(spacing: PSpacing.small) {
                Text(.introTitle)
                    .pFont(.headingMd).foregroundStyle(PColor.textPrimary)
                Text(.introSubtitle)
                    .pFont(.bodyLg).foregroundStyle(PColor.textSecondary)
            }
            .multilineTextAlignment(.center)

            Spacer(minLength: 0)
            
            VStack(spacing: PSpacing.medium) {
                if viewModel.notice == .sessionExpired {
                    Text(.sessionExpiredNotice)
                        .pFont(.bodySm).foregroundStyle(PColor.textSecondary)
                }
                if viewModel.problem == .tryAgain {
                    Text(.networkError)
                        .pFont(.bodySm).foregroundStyle(PColor.error)
                }

                PButton(
                    title: viewModel.hasSavedSession ? String(localized: .resume) : String(localized: .start),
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
