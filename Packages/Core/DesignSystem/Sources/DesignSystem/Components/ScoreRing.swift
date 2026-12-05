import SwiftUI

public struct ScoreRing: View {
    let progress: Double
    let value: String
    let caption: String
    @State private var shownProgress: Double = 0

    public init(progress: Double, value: String, caption: String) {
        self.progress = min(max(progress, 0), 1)
        self.value = value
        self.caption = caption
    }

    public var body: some View {
        ZStack {
            Circle()
                .inset(by: PSize.ringStroke / 2)
                .stroke(PColor.primarySubtle, lineWidth: PSize.ringStroke)

            Circle()
                .inset(by: PSize.ringStroke / 2)
                .trim(from: 0, to: shownProgress)
                .stroke(PColor.primary, lineWidth: PSize.ringStroke)
                .rotationEffect(.degrees(-90))

            VStack(spacing: 0) {
                Text(value).pFont(.headingXLg).foregroundStyle(PColor.textPrimary)
                Text(caption).pFont(.bodyMd).foregroundStyle(PColor.textSecondary)
            }
        }
        .frame(width: PSize.ringDiameter, height: PSize.ringDiameter)
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) { shownProgress = progress }
        }
    }
}

#Preview {
    VStack(spacing: PSpacing.xxxLarge) {
        ScoreRing(progress: 0.78, value: "78", caption: "/100")
        ScoreRing(progress: 0.25, value: "25", caption: "/100")
    }
}
