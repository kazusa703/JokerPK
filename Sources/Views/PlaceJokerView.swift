import SwiftUI

struct PlaceJokerView: View {
    let viewModel: GameViewModel

    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 8) {
                Text(viewModel.attackerName)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.yellow)
                Text("ジョーカーを置く場所を選べ")
                    .font(.headline)
                    .foregroundStyle(.white)
            }

            HStack(spacing: 16) {
                ForEach(0 ..< viewModel.choiceCount, id: \.self) { index in
                    Button {
                        viewModel.placeJoker(at: index)
                    } label: {
                        VStack(spacing: 8) {
                            CardView(
                                isFaceUp: true,
                                isJoker: false,
                                cardIndex: index,
                                size: cardSize
                            )
                            Text(positionLabel(index))
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.7))
                        }
                    }
                }
            }

            Text("🃏 ジョーカーをどこに隠す？")
                .font(.callout)
                .foregroundStyle(.white.opacity(0.5))
        }
    }

    private var cardSize: CGSize {
        let width: CGFloat = viewModel.choiceCount == 2 ? 120 : 90
        return CGSize(width: width, height: width * 1.4)
    }

    private func positionLabel(_ index: Int) -> String {
        if viewModel.choiceCount == 2 {
            return index == 0 ? "左" : "右"
        } else {
            switch index {
            case 0: return "左"
            case 1: return "中"
            default: return "右"
            }
        }
    }
}
