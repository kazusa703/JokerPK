import SwiftUI

struct GameOverView: View {
    let viewModel: GameViewModel
    let onPlayAgain: () -> Void
    let onExit: () -> Void

    @State private var showContent = false

    var body: some View {
        VStack(spacing: 30) {
            if showContent {
                VStack(spacing: 16) {
                    Text("🏆")
                        .font(.system(size: 80))

                    if let winner = viewModel.winnerName {
                        Text("\(winner) WIN!")
                            .font(.system(size: 36, weight: .black, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.yellow, .orange],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                    } else {
                        Text("GAME OVER")
                            .font(.system(size: 36, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                    }

                    HStack(spacing: 18) {
                        scoreColumn(name: "Player 1", score: viewModel.player1Score, accent: .yellow)
                        Text("-")
                            .font(.system(size: 32, weight: .black, design: .rounded))
                            .foregroundStyle(.white.opacity(0.6))
                        scoreColumn(name: "Player 2", score: viewModel.player2Score, accent: .green)
                    }

                    Text("\(viewModel.matchCount) マッチ・\(viewModel.gameMode.displayName)")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.7))
                }
                .transition(.scale.combined(with: .opacity))

                VStack(spacing: 12) {
                    Button {
                        onPlayAgain()
                    } label: {
                        Text("もう一度")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.8, green: 0.15, blue: 0.15), Color(red: 0.6, green: 0.1, blue: 0.1)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                ),
                                in: RoundedRectangle(cornerRadius: 14)
                            )
                    }

                    Button {
                        onExit()
                    } label: {
                        Text("タイトルに戻る")
                            .font(.callout)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }
                .padding(.horizontal, 60)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .onAppear {
            withAnimation(.spring(duration: 0.6).delay(0.3)) {
                showContent = true
            }
        }
    }

    private func scoreColumn(name: String, score: Int, accent: Color) -> some View {
        VStack(spacing: 4) {
            Text(name)
                .font(.caption.weight(.bold))
                .foregroundStyle(accent)
            Text("\(score)")
                .font(.system(size: 44, weight: .black, design: .rounded))
                .foregroundStyle(.white)
        }
    }
}
