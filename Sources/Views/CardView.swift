import SwiftUI

struct CardView: View {
    let isFaceUp: Bool
    let isJoker: Bool
    /// 0 = red diamond, 1 = black diamond (used to color the decoy face)
    let cardIndex: Int
    var size: CGSize = .init(width: 120, height: 168)
    var isSelected: Bool = false
    /// 0 = back/decoy, 180 = revealed face. Above 90 shows the real face.
    var flipAngle: Double = 0

    private var showingFace: Bool {
        if flipAngle > 0 {
            return flipAngle >= 90
        }
        return isFaceUp
    }

    private var suitColor: Color {
        cardIndex == 0 ? Color(red: 0.85, green: 0.10, blue: 0.10) : Color.black
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .frame(width: size.width, height: size.height)

            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(isSelected ? Color.yellow : Color.gray.opacity(0.35), lineWidth: isSelected ? 3 : 1)
                .frame(width: size.width, height: size.height)

            Group {
                if showingFace {
                    if isJoker {
                        jokerFace
                    } else {
                        diamondAceFace
                    }
                } else {
                    // Decoy back: show the same Diamond A so the picker can tell positions apart.
                    diamondAceFace
                }
            }
            .frame(width: size.width, height: size.height)
            // Counter-rotate only when the parent has actually flipped, otherwise text mirrors.
            .rotation3DEffect(.degrees(flipAngle > 0 ? 180 : 0), axis: (x: 0, y: 1, z: 0))
        }
        .shadow(color: .black.opacity(0.3), radius: 8, y: 4)
        .rotation3DEffect(.degrees(flipAngle), axis: (x: 0, y: 1, z: 0))
    }

    private var jokerFace: some View {
        Text("🃏")
            .font(.system(size: size.height * 0.85))
            .minimumScaleFactor(0.5)
            .frame(width: size.width, height: size.height)
    }

    private var diamondAceFace: some View {
        ZStack {
            cornerLabel
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .padding(.leading, size.width * 0.08)
                .padding(.top, size.height * 0.05)

            Text("♦")
                .font(.system(size: size.width * 0.6, weight: .bold))
                .foregroundStyle(suitColor)

            cornerLabel
                .rotationEffect(.degrees(180))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .padding(.trailing, size.width * 0.08)
                .padding(.bottom, size.height * 0.05)
        }
    }

    private var cornerLabel: some View {
        VStack(spacing: -2) {
            Text("A")
                .font(.system(size: size.width * 0.2, weight: .bold, design: .serif))
            Text("♦")
                .font(.system(size: size.width * 0.18, weight: .bold))
        }
        .foregroundStyle(suitColor)
    }
}
