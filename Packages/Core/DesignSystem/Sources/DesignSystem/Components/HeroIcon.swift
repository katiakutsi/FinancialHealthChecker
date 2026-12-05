import SwiftUI

public struct HeroIcon: View {
    let icon: PIcon

    public init(icon: PIcon) {
        self.icon = icon
    }

    public var body: some View {
        ZStack {
            Circle()
                .fill(PColor.primarySubtle)
                .frame(width: PSize.heroHalo, height: PSize.heroHalo)

            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            PColor.primary,
                            PColor.backgroundDark
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: PSize.heroCircle, height: PSize.heroCircle)

            icon.image
                .font(.system(size: 36, weight: .semibold))
                .foregroundStyle(PColor.textOnDark)
        }
        .accessibilityHidden(true)
    }
}

#Preview { HeroIcon(icon: .trendingUp) }
