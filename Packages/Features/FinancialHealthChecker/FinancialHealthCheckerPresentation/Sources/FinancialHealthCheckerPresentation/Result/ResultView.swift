import SwiftUI
import DesignSystem

struct ResultView: View {
    let viewModel: ResultViewModel

    var body: some View {
        VStack(spacing: PSpacing.xxLarge) {
            Spacer(minLength: 0)

            ScoreRing(progress: viewModel.progress,
                      value: viewModel.scoreText,
                      caption: "/100")

            VStack(spacing: PSpacing.small) {
                Text(viewModel.categoryTitle)
                    .pFont(.headingMd).foregroundStyle(PColor.textPrimary)
                Text(viewModel.categoryMessage)
                    .pFont(.bodyLg).foregroundStyle(PColor.textSecondary)
            }
            .multilineTextAlignment(.center)

            Spacer(minLength: 0)

            VStack(spacing: PSpacing.medium) {
                PButton(title: "Finish") { viewModel.finish() }
                PButton(title: "Retake", variant: .secondary, leadingIcon: .retake) {
                    viewModel.retake()
                }
            }
        }
        .padding(PSpacing.xxLarge)
        .background(PColor.background)
        .navigationBarBackButtonHidden()
    }
}
