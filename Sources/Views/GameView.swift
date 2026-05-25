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
                if viewModel.phase != .gameOver {
                    PKScoreboardView(
                        results: viewModel.results,
                        currentRound: viewModel.currentRound,
                        placerIsPlayer1: viewModel.placerIsPlayer1,
                        phaseIsRoundResult: viewModel.phase == .roundResult
                    )
                    .padding(.top, 8)
                }

                Spacer()

                switch viewModel.phase {
                case .placeJoker:
                    PlaceJokerView(viewModel: viewModel)
                case .handover:
                    HandoverView(
                        defenderName: viewModel.pickerName,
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
