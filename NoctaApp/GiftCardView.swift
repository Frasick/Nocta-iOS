import NoctaCore
import SwiftUI

struct GiftCardView: View {
    let type: NoctaGiftType
    let backdrop: NoctaBackdrop
    var compact = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: compact ? 16 : 24, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(noctaHex: backdrop.centerHex),
                            Color(noctaHex: backdrop.edgeHex)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            RoundedRectangle(cornerRadius: compact ? 16 : 24, style: .continuous)
                .stroke(Color.white.opacity(0.16), lineWidth: 1)
            VStack(spacing: compact ? 4 : 8) {
                Text(type.emoji)
                    .font(.system(size: compact ? 30 : 48))
                Text(type.name)
                    .font(.system(size: compact ? 11 : 14, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color(noctaHex: backdrop.textHex))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                if !compact {
                    Text("\(type.price) ⭐")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundStyle(Color(noctaHex: backdrop.textHex).opacity(0.72))
                }
            }
            .padding(8)
        }
        .frame(height: compact ? 96 : 148)
    }
}
