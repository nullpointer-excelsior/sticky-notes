import Foundation

/// Background palette available for a note. The raw value is the stable
/// identifier that gets persisted, so cases must not be renamed.
enum NoteColor: String, Codable, CaseIterable, Sendable, Hashable {
    case yellow
    case green
    case blue
    case skyBlue
    case pink
    case purple
    case orange
    case gray
    case red
    case mint
    case teal
    case lavender
    case brown

    /// Returns a color picked uniformly at random from the full palette.
    static func random() -> NoteColor {
        allCases.randomElement() ?? .yellow
    }

    var displayName: String {
        switch self {
        case .yellow: "Yellow"
        case .green: "Green"
        case .blue: "Blue"
        case .skyBlue: "Sky Blue"
        case .pink: "Pink"
        case .purple: "Purple"
        case .orange: "Orange"
        case .gray: "Gray"
        case .red: "Red"
        case .mint: "Mint"
        case .teal: "Teal"
        case .lavender: "Lavender"
        case .brown: "Brown"
        }
    }

    var red: Double {
        switch self {
        case .yellow: 1.00
        case .green: 0.60
        case .blue: 0.40
        case .skyBlue: 0.62
        case .pink: 1.00
        case .purple: 0.78
        case .orange: 1.00
        case .gray: 0.85
        case .red: 0.96
        case .mint: 0.60
        case .teal: 0.30
        case .lavender: 0.85
        case .brown: 0.70
        }
    }

    var greenComponent: Double {
        switch self {
        case .yellow: 0.90
        case .green: 0.87
        case .blue: 0.62
        case .skyBlue: 0.86
        case .pink: 0.60
        case .purple: 0.58
        case .orange: 0.62
        case .gray: 0.85
        case .red: 0.45
        case .mint: 0.95
        case .teal: 0.80
        case .lavender: 0.78
        case .brown: 0.50
        }
    }

    var blueComponent: Double {
        switch self {
        case .yellow: 0.35
        case .green: 0.45
        case .blue: 0.95
        case .skyBlue: 1.00
        case .pink: 0.78
        case .purple: 0.96
        case .orange: 0.20
        case .gray: 0.86
        case .red: 0.43
        case .mint: 0.72
        case .teal: 0.80
        case .lavender: 1.00
        case .brown: 0.32
        }
    }
}
