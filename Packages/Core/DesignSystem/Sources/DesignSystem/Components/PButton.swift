import SwiftUI

public struct PButton: View {
    public enum Variant {
        case primary
        case secondary
        case destructive
    }

    let title: String
    let variant: Variant
    let leadingIcon: PIcon?
    let trailingIcon: PIcon?
    let isLoading: Bool
    let action: () -> Void
    @Environment(\.isEnabled) private var isEnabled

    public init(
        title: String,
        variant: Variant = .primary,
        leadingIcon: PIcon? = nil,
        trailingIcon: PIcon? = nil,
        isLoading: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            ZStack {
                HStack(spacing: PSpacing.small) {
                    if let leadingIcon { leadingIcon.image }
                    Text(title)
                    if let trailingIcon { trailingIcon.image }
                }
                .opacity(isLoading ? 0 : 1)

                if isLoading { ProgressView() }
            }
            .pFont(.bodyLgMd)
            .frame(maxWidth: .infinity)
            .frame(height: PSize.buttonHeight)
        }
        .disabled(isLoading)
        .buttonStyle(PButtonStyle(variant: variant, isEnabled: isEnabled, isLoading: isLoading))
        .accessibilityValue(isLoading ? "Loading" : "")
    }
}

struct PButtonStyle: ButtonStyle {
    let variant: PButton.Variant
    let isEnabled: Bool
    let isLoading: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
                .foregroundStyle(foreground)
                .tint(foreground)
                .background(fill(isPressed: configuration.isPressed), in: Capsule())
                .overlay { Capsule().strokeBorder(border, lineWidth: 1) }
                .opacity(isEnabled || isLoading ? 1 : 0.4)
    }

    private var foreground: Color {
        switch variant {
        case .primary, .destructive:
            PColor.textOnPrimary
        case .secondary:
            PColor.primary
        }
    }

    private func fill(isPressed: Bool) -> Color {
        switch variant {
        case .primary:
            isPressed ? PColor.primaryHover : PColor.primary
        case .secondary:
            isPressed ? PColor.primarySubtle : .clear
        case .destructive:
            isPressed ? PColor.error.opacity(0.85) : PColor.error
        }
    }

    private var border: Color {
        variant == .secondary ? PColor.primary : .clear
    }
}

#Preview {
    VStack(spacing: PSpacing.large) {
        PButton(title: "Finish") {}
        PButton(title: "Retake", variant: .secondary, leadingIcon: .retake) {}
        PButton(title: "Delete", variant: .destructive) {}
        PButton(title: "Submit") {}.disabled(true)
    }
    .padding(PSpacing.xxLarge)
}
