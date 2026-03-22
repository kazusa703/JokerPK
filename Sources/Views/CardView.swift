import SwiftUI

struct CardView: View {
    let isFaceUp: Bool
    let isJoker: Bool
    let cardIndex: Int
    var size: CGSize = .init(width: 120, height: 168)
    var isSelected: Bool = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(cardBackground)
                .frame(width: size.width, height: size.height)

            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(isSelected ? Color.yellow : Color.white.opacity(0.3), lineWidth: isSelected ? 3 : 1)
                .frame(width: size.width, height: size.height)

            if isFaceUp {
                if isJoker {
                    VStack(spacing: 4) {
                        Text("🃏")
                            .font(.system(size: size.width * 0.4))
                        Text("JOKER")
                            .font(.system(size: size.width * 0.12, weight: .black))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.red, .orange],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    }
                } else {
                    VStack(spacing: 4) {
                        Text(safeSymbol)
                            .font(.system(size: size.width * 0.35))
                        Text("SAFE")
                            .font(.system(size: size.width * 0.1, weight: .bold))
                            .foregroundStyle(.green)
                    }
                }
            } else {
                // Card back
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.6, green: 0.1, blue: 0.1), Color(red: 0.4, green: 0.05, blue: 0.05)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .padding(6)
                    .frame(width: size.width, height: size.height)

                Text("?")
                    .font(.system(size: size.width * 0.4, weight: .bold))
                    .foregroundStyle(.yellow.opacity(0.6))
            }
        }
        .shadow(color: .black.opacity(0.3), radius: 8, y: 4)
    }

    private var cardBackground: Color {
        if isFaceUp {
            return .white
        }
        return Color(red: 0.5, green: 0.08, blue: 0.08)
    }

    private var safeSymbol: String {
        let symbols = ["♠️", "♥️", "♦️", "♣️"]
        return symbols[cardIndex % symbols.count]
    }
}
