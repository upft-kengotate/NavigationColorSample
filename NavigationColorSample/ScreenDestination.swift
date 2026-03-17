import UIKit

enum ScreenDestination: Int, CaseIterable {
    case a
    case b
    case c

    var title: String {
        switch self {
        case .a:
            return "A"
        case .b:
            return "B"
        case .c:
            return "C"
        }
    }

    var message: String {
        switch self {
        case .a:
            return "NavigationBar の色を検証するための SwiftUI 画面 A"
        case .b:
            return "NavigationBar の色を検証するための SwiftUI 画面 B"
        case .c:
            return "NavigationBar の色を検証するための SwiftUI 画面 C"
        }
    }

    var tintColor: UIColor {
        switch self {
        case .a:
            return .systemRed
        case .b:
            return .systemGreen
        case .c:
            return .systemBlue
        }
    }

    var navigationBarBackgroundColor: UIColor {
        switch self {
        case .a:
            return .systemTeal
        case .b:
            return .systemBlue
        case .c:
            return .systemOrange
        }
    }

    var navigationBarForegroundColor: UIColor {
        switch self {
        case .a:
            return .white
        case .b:
            return .white
        case .c:
            return .black
        }
    }
}
