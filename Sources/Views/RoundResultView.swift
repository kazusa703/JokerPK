import SwiftUI

struct RoundResultView: View {
    let viewModel: GameViewModel

    @State private var showCards = false
    @State private var showResult = false

    var body: some View {
        VStack(spacing: 30) {
            HStack(spacing: 16) {
                ForEach(0 ..< viewModel.choiceCount, id: \.self) { index in
                    CardView(
                        isFaceUp: showCards,
                        isJoker: index == viewModel.jokerPosition,
                        cardIndex: index,
                        size: cardSize
                    )
                }
            }
            .animation(.spring(duration: 0.5), value: showCards)

            if showResult {
                VStack(spacing: 12) {
                    if viewModel.lastPickedJoker {
                        Text("💀 ジョーカーを引いた！")
                            .font(.title)
                            .fontWeight(.black)
                            .foregroundStyle(.red)
                        Text("\(viewModel.placerName) のキック成功！")
                            .font(.headline)
                            .foregroundStyle(.yellow)
                    } else {
                        Text("✨ セーフ！")
                            .font(.title)
                            .fontWeight(.black)
                            .foregroundStyle(.green)
                        Text("\(viewModel.pickerName) が回避！")
                            .font(.headline)
                            .foregroundStyle(.cyan)
                    }
                    Text("次は \(viewModel.pickerName) が配置")
                        .font(.callout)
                        .foregroundStyle(.white.opacity(0.7))
                }
                .transition(.scale.combined(with: .opacity))

                Button {
                    viewModel.proceedToNext()
                } label: {
                    Text(nextButtonText)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(.orange.gradient, in: RoundedRectangle(cornerRadius: 14))
                }
                .padding(.horizontal, 60)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                showCards = true
            }
            withAnimation(.spring(duration: 0.5).delay(1.0)) {
                showResult = true
            }
        }
    }

    private var cardSize: CGSize {
        let width: CGFloat = viewModel.choiceCount == 2 ? 120 : 90
        return CGSize(width: width, height: width * 1.4)
    }

    private var nextButtonText: String {
        viewModel.lastPickedJoker ? "リザルトへ →" : "次のラウンドへ →"
    }
}
