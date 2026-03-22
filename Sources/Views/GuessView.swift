import SwiftUI

struct GuessView: View {
    let viewModel: GameViewModel

    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 8) {
                Text(viewModel.defenderName)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.cyan)
                Text("カードを1枚選べ")
                    .font(.headline)
                    .foregroundStyle(.white)
                Text("ジョーカーを引いたら負け！")
                    .font(.callout)
                    .foregroundStyle(.red.opacity(0.8))
            }

            HStack(spacing: 16) {
                ForEach(0 ..< viewModel.choiceCount, id: \.self) { index in
                    Button {
                        viewModel.makeGuess(position: index)
                    } label: {
                        VStack(spacing: 8) {
                            CardView(
                                isFaceUp: false,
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
