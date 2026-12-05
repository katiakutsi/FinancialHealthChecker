import SwiftUI

public struct PProgressBar: View {
    let progress: Double

    public init(progress: Double) {
        self.progress = progress
    }

    public var body: some View {
        Rectangle()
            .fill(PColor.primarySubtle)
            .overlay(alignment: .leading) {
                Rectangle()
                    .fill(PColor.primary)
                    .scaleEffect(x: clamped, anchor: .leading)
            }
            .frame(height: PSize.progressBarHeight)
            .accessibilityElement()
            .accessibilityLabel("Progress")
            .accessibilityValue("\(Int(clamped * 100)) percent")
    }

    private var clamped: Double { min(max(progress, 0), 1) }
}

#Preview { PProgressBar(progress: 0.4).padding(.vertical) }
