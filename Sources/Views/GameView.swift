import SwiftUI

struct GameView: View {
    @Bindable var viewModel: GameViewModel
    let adManager: InterstitialAdManager
    let onExit: () -> Void

    var body: some View {
        ZStack {
            Color(red: 0.05, green: 0.20, blue: 0.10)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // PK Scoreboard (always visible)
                PKScoreboardView(
                    player1Results: viewModel.player1Results,
                    player2Results: viewModel.player2Results,
                    player1Score: viewModel.player1Score,
                    player2Score: viewModel.player2Score,
                    currentRound: viewModel.currentRound,
                    isFirstHalf: viewModel.isFirstHalf,
                    isSuddenDeath: viewModel.isSuddenDeath
                )
                .padding(.top, 8)

                Spacer()

                // Phase content
                switch viewModel.phase {
                case .placeJoker:
                    PlaceJokerView(viewModel: viewModel)
                case .handover:
                    HandoverView(
                        defenderName: viewModel.defenderName,
                        onReady: { viewModel.proceedToGuess() }
                    )
                case .guess:
                    GuessView(viewModel: viewModel)
                case .roundResult:
                    RoundResultView(viewModel: viewModel)
                case .gameOver:
                    GameOverView(viewModel: viewModel, onPlayAgain: {
                        viewModel.startNewGame()
                    }, onExit: onExit)
                }

                Spacer()
            }
        }
        .onChange(of: viewModel.showInterstitialTrigger) { _, newValue in
            if newValue {
                viewModel.showInterstitialTrigger = false
                adManager.showAd()
            }
        }
    }
}
