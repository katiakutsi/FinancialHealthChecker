import SwiftUI

public struct OptionRow: View {
    public enum Indicator { case radio, checkbox }

    let title: String
    let indicator: Indicator
    let isSelected: Bool
    let action: () -> Void

    public init(
        title: String,
        indicator: Indicator,
        isSelected: Bool,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.indicator = indicator
        self.isSelected = isSelected
        self.action = action
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: PRadius.medium)

        Button(action: action) {
            HStack(spacing: PSpacing.medium) {
                indicatorView
                Text(title)
                    .pFont(.bodyLg)
                    .foregroundStyle(PColor.textPrimary)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, PSpacing.large)
            .padding(.vertical, PSpacing.medium)
            .frame(minHeight: PSize.checkBoxHeight)
            .background(isSelected ? PColor.selectedSubtle : PColor.surface, in: shape)
            .overlay { shape.strokeBorder(isSelected ? PColor.selected : PColor.border, lineWidth: 1) }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private var indicatorView: some View {
        let color = isSelected ? PColor.selected : PColor.borderStrong

        switch indicator {
        case .radio:
            ZStack {
                Circle().strokeBorder(color, lineWidth: 2)
                if isSelected { Circle().fill(color).padding(5) }
            }
            .frame(width: PSize.indicatorSize, height: PSize.indicatorSize)

        case .checkbox:
            let box = RoundedRectangle(cornerRadius: 4)
            ZStack {
                box.fill(isSelected ? color : .clear)
                box.strokeBorder(color, lineWidth: 2)
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(PColor.textOnPrimary)
                }
            }
            .frame(width: PSize.indicatorSize, height: PSize.indicatorSize)
        }
    }
}

#Preview {
    VStack(spacing: PSpacing.medium) {
        OptionRow(title: "Cash savings", indicator: .radio, isSelected: true) {}
        OptionRow(title: "Stocks & Shares ISA", indicator: .radio, isSelected: false) {}
        OptionRow(title: "Pension", indicator: .checkbox, isSelected: true) {}
        OptionRow(title: "A very long option title that the server might send and that has to wrap onto a second line",
                  indicator: .checkbox, isSelected: false) {}
    }
    .padding(PSpacing.xxLarge)
}
