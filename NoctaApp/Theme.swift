import NoctaCore
import SwiftUI

enum NoctaTheme {
    static let accent = Color(red: 0.55, green: 0.45, blue: 1.0)
    static let background = Color(red: 0.035, green: 0.04, blue: 0.07)
    static let card = Color.white.opacity(0.065)
    static let red = Color(red: 0.88, green: 0.28, blue: 0.25)
    static let gold = Color(red: 0.95, green: 0.77, blue: 0.33)
    static let muted = Color.white.opacity(0.62)
}

extension Color {
    init(noctaHex: String, fallback: Color = .gray) {
        if let value = NoctaHexColor(hex: noctaHex) {
            self.init(red: value.red, green: value.green, blue: value.blue)
        } else {
            self = fallback
        }
    }
}

struct NoctaCard<Content: View>: View {
    private let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(NoctaTheme.card)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(Color.white.opacity(0.07), lineWidth: 1)
            )
    }
}

struct NoctaBadgePill: View {
    let badge: NoctaBadge

    var body: some View {
        Text(badge.label)
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .lineLimit(1)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(
                Capsule(style: .continuous)
                    .fill(Color(noctaHex: badge.backgroundHex))
            )
            .foregroundStyle(Color(noctaHex: badge.foregroundHex))
    }
}

struct NoctaBackground: View {
    var body: some View {
        LinearGradient(
            colors: [
                NoctaTheme.background,
                Color(red: 0.09, green: 0.06, blue: 0.17),
                NoctaTheme.background
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}
