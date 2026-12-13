import SwiftUI

enum BudgetCardStyle {
    static let border = Color(uiColor: .separator)
    static let primaryText = Color.primary
    static let secondaryText = Color.secondary
    static let green = Color(hex: "#047857") ?? .green
    static let greenBackground = Color(hex: "#F0FDF4") ?? .green.opacity(0.08)
    static let red = Color(hex: "#9F1239") ?? .red
    static let redBackground = Color(hex: "#FFF1F2") ?? .red.opacity(0.08)
    static let blue = Color(hex: "#2563EB") ?? .blue
    static let blueBackground = Color(hex: "#EFF6FF") ?? .blue.opacity(0.08)
    static let purple = Color(hex: "#7C3AED") ?? .purple
    static let purpleBackground = Color(hex: "#F5F0FF") ?? .purple.opacity(0.08)
    static let savingsBackground = Color(hex: "#E8F5E9") ?? .green.opacity(0.1)
    static let savingsTagText = Color(hex: "#1B5E20") ?? .green
    static let neutralTile = Color(uiColor: .secondarySystemBackground)
    static let savingsProgress = Color(hex: "#10B981") ?? .mint
}

struct BudgetCardPalette {
    let surface: LinearGradient
    let border: Color
    let title: Color
    let secondaryText: Color
    let income: Color
    let expense: Color
    let accent: Color
    let accentFill: Color

    static func balance(in colorScheme: ColorScheme) -> Self {
        colorScheme == .dark ? graphite : indigo
    }

    static func savings(in colorScheme: ColorScheme) -> Self {
        colorScheme == .dark ? darkTeal : lightTeal
    }

    private static let graphite = Self(
        start: 0x22222D, end: 0x22222D, border: 0x474657,
        title: 0xF8F7FD, secondaryText: 0xB4B2C7, income: 0x79DFBB,
        expense: 0xFFA6BF, accent: 0xC2BBFF, accentFill: 0x34315B
    )
    private static let indigo = Self(
        start: 0x544BAF, end: 0x38327F, border: 0x746ACC,
        title: 0xFFFFFF, secondaryText: 0xEAE5FF, income: 0xB6F1DF,
        expense: 0xFFD0E2, accent: 0xF2EEFF, accentFill: 0x695FC4
    )
    private static let darkTeal = Self(
        start: 0x202E2B, end: 0x1B2524, border: 0x415751,
        title: 0xF1FAF6, secondaryText: 0xB0C7BD, income: 0x8AE0BB,
        expense: 0xFFA6BF, accent: 0xA7E6CA, accentFill: 0x2B473D
    )
    private static let lightTeal = Self(
        start: 0xEDF8F4, end: 0xDBEFE7, border: 0x9CC8B8,
        title: 0x142E27, secondaryText: 0x3E6558, income: 0x087158,
        expense: 0xA32349, accent: 0x175D49, accentFill: 0xD1EBE0
    )

    private init(
        start: UInt32, end: UInt32, border: UInt32,
        title: UInt32, secondaryText: UInt32, income: UInt32,
        expense: UInt32, accent: UInt32, accentFill: UInt32
    ) {
        surface = LinearGradient(
            colors: [Self.color(start), Self.color(end)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        self.border = Self.color(border)
        self.title = Self.color(title)
        self.secondaryText = Self.color(secondaryText)
        self.income = Self.color(income)
        self.expense = Self.color(expense)
        self.accent = Self.color(accent)
        self.accentFill = Self.color(accentFill)
    }

    private static func color(_ rgb: UInt32) -> Color {
        Color(
            red: Double((rgb >> 16) & 255) / 255,
            green: Double((rgb >> 8) & 255) / 255,
            blue: Double(rgb & 255) / 255
        )
    }
}
