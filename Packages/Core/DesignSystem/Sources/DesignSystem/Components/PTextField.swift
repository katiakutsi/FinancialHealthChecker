import SwiftUI

public struct PTextField: View {
    @Binding var text: String
    let placeholder: String
    let label: String?
    let prefix: String?
    let errorMessage: String?
    let isNumeric: Bool
    let focusOnAppear: Bool
    @FocusState private var isFocused: Bool

    public init(
        text: Binding<String>,
        placeholder: String,
        label: String? = nil,
        prefix: String? = nil,
        errorMessage: String? = nil,
        isNumeric: Bool = false,
        focusOnAppear: Bool = false
    ) {
        self._text = text
        self.placeholder = placeholder
        self.label = label
        self.prefix = prefix
        self.errorMessage = errorMessage
        self.isNumeric = isNumeric
        self.focusOnAppear = focusOnAppear
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: PRadius.medium)

        VStack(alignment: .leading, spacing: PSpacing.small) {
            if let label {
                Text(label).pFont(.bodyMdMd).foregroundStyle(PColor.textPrimary)
            }

            HStack(spacing: PSpacing.small) {
                if let prefix {
                    Text(prefix).pFont(.bodyLg).foregroundStyle(PColor.textSecondary)
                }
                TextField(placeholder, text: $text)
                    .pFont(.bodyLg)
                    .foregroundStyle(PColor.textPrimary)
                    .focused($isFocused)
                    .keyboardType(isNumeric ? .decimalPad : .default)
                    .onChange(of: text) { _, newText in
                        guard isNumeric else { return }
                        let cleaned = Self.numericOnly(newText)
                        if cleaned != newText { text = cleaned }
                    }
            }
            .padding(.horizontal, PSpacing.large)
            .frame(height: PSize.textFieldHeight)
            .background(PColor.surface, in: shape)
            .overlay { shape.strokeBorder(borderColor, lineWidth: borderWidth) }
            .contentShape(shape)
            .onTapGesture { isFocused = true }

            if let errorMessage {
                Text(errorMessage).pFont(.bodySm).foregroundStyle(PColor.error)
            }
        }
        .task {
            guard focusOnAppear else { return }
            try? await Task.sleep(for: .milliseconds(350))
            guard !Task.isCancelled else { return }
            isFocused = true
        }
    }

    private var borderColor: Color {
        if errorMessage != nil { return PColor.error }
        return isFocused ? PColor.selected : PColor.border
    }

    private var borderWidth: CGFloat {
        errorMessage != nil || isFocused ? 2 : 1
    }
    
    private static func numericOnly(_ input: String) -> String {
        var result = ""
        var hasSeparator = false
        for character in input {
            if character.isASCII, character.isNumber {
                result.append(character)
            } else if (character == "." || character == ","), !hasSeparator {
                result.append(".")
                hasSeparator = true
            }
        }
        return result
    }
}

#Preview {
    @Previewable @State var amount = ""
    @Previewable @State var wrong = "-5"

    VStack(spacing: PSpacing.xxLarge) {
        PTextField(text: $amount, placeholder: "Amount", label: "Monthly income",
                   prefix: "£", isNumeric: true)
        PTextField(text: $wrong, placeholder: "Amount", prefix: "£",
                   errorMessage: "Must be at least 0", isNumeric: true)
    }
    .padding(PSpacing.xxLarge)
}
