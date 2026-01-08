import SwiftUI

// MARK: - Accent Theme Model
enum AccentTheme: String, CaseIterable, Identifiable {

    // System colors
    case blue, green, red, orange, yellow, purple
    case pink, teal, indigo, cyan, mint, brown
    case gray, black

    // Extended professional palette
    case sky, lime, coral, magenta, navy
    case gold, olive, maroon, plum, peach
    case lavender, aqua, steel, sand, chocolate
    case emerald, ruby, sapphire, charcoal
    case forest, sunset, ocean, rose
    case slate, ivory, mocha, copper

    var id: String { rawValue }
}

// MARK: - Theme Manager (Accent Only)
final class ThemeManager: ObservableObject {

    // Persist selected accent color
    @AppStorage("accentTheme") var accentTheme: AccentTheme = .blue

    // Public accent color (used by .tint)
    var accentColor: Color {
        color(for: accentTheme)
    }

    // Centralized color mapping
    func color(for theme: AccentTheme) -> Color {
        switch theme {

        // System colors
        case .blue: return .blue
        case .green: return .green
        case .red: return .red
        case .orange: return .orange
        case .yellow: return .yellow
        case .purple: return .purple
        case .pink: return .pink
        case .teal: return .teal
        case .indigo: return .indigo
        case .cyan: return .cyan
        case .mint: return .mint
        case .brown: return .brown
        case .gray: return .gray
        case .black: return .black

        // Extended palette (custom tuned)
        case .sky: return Color(red: 0.45, green: 0.75, blue: 0.95)
        case .lime: return Color(red: 0.70, green: 0.90, blue: 0.30)
        case .coral: return Color(red: 1.00, green: 0.45, blue: 0.40)
        case .magenta: return Color(red: 0.80, green: 0.20, blue: 0.60)
        case .navy: return Color(red: 0.10, green: 0.20, blue: 0.50)
        case .gold: return Color(red: 0.85, green: 0.65, blue: 0.10)
        case .olive: return Color(red: 0.50, green: 0.55, blue: 0.20)
        case .maroon: return Color(red: 0.55, green: 0.10, blue: 0.20)
        case .plum: return Color(red: 0.55, green: 0.30, blue: 0.55)
        case .peach: return Color(red: 1.00, green: 0.75, blue: 0.60)
        case .lavender: return Color(red: 0.75, green: 0.70, blue: 0.90)
        case .aqua: return Color(red: 0.30, green: 0.85, blue: 0.85)
        case .steel: return Color(red: 0.45, green: 0.50, blue: 0.55)
        case .sand: return Color(red: 0.85, green: 0.80, blue: 0.65)
        case .chocolate: return Color(red: 0.45, green: 0.25, blue: 0.15)
        case .emerald: return Color(red: 0.10, green: 0.65, blue: 0.45)
        case .ruby: return Color(red: 0.75, green: 0.10, blue: 0.25)
        case .sapphire: return Color(red: 0.10, green: 0.30, blue: 0.75)
        case .charcoal: return Color(red: 0.20, green: 0.20, blue: 0.22)
        case .forest: return Color(red: 0.15, green: 0.45, blue: 0.25)
        case .sunset: return Color(red: 0.95, green: 0.45, blue: 0.35)
        case .ocean: return Color(red: 0.15, green: 0.55, blue: 0.75)
        case .rose: return Color(red: 0.90, green: 0.40, blue: 0.55)
        case .slate: return Color(red: 0.35, green: 0.40, blue: 0.45)
        case .ivory: return Color(red: 0.98, green: 0.96, blue: 0.90)
        case .mocha: return Color(red: 0.40, green: 0.30, blue: 0.25)
        case .copper: return Color(red: 0.72, green: 0.45, blue: 0.20)
        }
    }
}
