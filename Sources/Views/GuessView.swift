import SwiftUI

struct GuessView: View {
    let viewModel: GameViewModel

    @State private var pickedIndex: Int? = nil
    @State private var flipAngle: Double = 0

    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 8) {
                Text(viewModel.pickerName)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.cyan)
                Text("\(viewModel.pickerName) がカードを選んでください")
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                Text("ジョーカーを引いたら負け！")
                    .font(.callout)
                    .foregroundStyle(.red.opacity(0.8))
            }
            .padding(.horizontal, 16)

            HStack(spacing: 16) {
                ForEach(0 ..< viewModel.choiceCount, id: \.self) { index in
                    Button {
                        guard pickedIndex == nil else { return }
                        reveal(index: index)
                    } label: {
                        VStack(spacing: 8) {
                            CardView(
                                isFaceUp: pickedIndex == index,
                                isJoker: index == viewModel.jokerPosition,
                                cardIndex: index,
                                size: cardSize,
                                isSelected: pickedIndex == index,
                                flipAngle: pickedIndex == index ? flipAngle : 0
                            )
                            Text(positionLabel(index))
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.7))
                        }
                    }
                    .disabled(pickedIndex != nil)
                }
            }
        }
    }

    private func reveal(index: Int) {
        pickedIndex = index
        Task { @MainActor in
            // Slow flip until the card edges teases the face.
            withAnimation(.easeIn(duration: 0.85)) {
                flipAngle = 88
            }
            try? await Task.sleep(for: .milliseconds(870))
            // Snap to fully revealed.
            withAnimation(.easeOut(duration: 0.22)) {
                flipAngle = 180
            }
            try? await Task.sleep(for: .milliseconds(320))
            viewModel.makeGuess(position: index)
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
