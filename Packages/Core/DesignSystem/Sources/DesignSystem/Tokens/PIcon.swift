import SwiftUI

public enum PIcon {
    case arrowRight
    case retake
    case trendingUp

    var image: Image {
        switch self {
        case .arrowRight:
            Image(systemName: "arrow.right")
        case .retake:
            Image(systemName: "arrow.counterclockwise")
        case .trendingUp:
            Image(systemName: "chart.line.uptrend.xyaxis")
        }
    }
}
