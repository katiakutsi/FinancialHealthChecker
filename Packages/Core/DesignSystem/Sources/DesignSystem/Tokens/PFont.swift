import SwiftUI

public enum PFont {
    case headingXLg
    case headingLg
    case headingMd
    case headingSm
    case headingXSm
    case bodyLg
    case bodyMd
    case bodySm
    case bodyLgMd
    case bodyMdMd
    case bodySmMd
    
    var font: Font {
        switch self {
        case .headingXLg:
            .system(size: 48, weight: .bold)
        case .headingLg:
            .system(size: 36, weight: .bold)
        case .headingMd:
            .system(size: 30, weight: .bold)
        case .headingSm:
            .system(size: 24, weight: .semibold)
        case .headingXSm:
            .system(size: 20, weight: .semibold)
        case .bodyLg:
            .system(size: 16, weight: .regular)
        case .bodyMd:
            .system(size: 14, weight: .regular)
        case .bodySm:
            .system(size: 12, weight: .regular)
        case .bodyLgMd:
            .system(size: 16, weight: .medium)
        case .bodyMdMd:
            .system(size: 14, weight: .medium)
        case .bodySmMd:
            .system(size: 12, weight: .medium)
        }
    }
}

extension View {
    public func pFont(_ style: PFont) -> some View {
        font(style.font)
    }
}
