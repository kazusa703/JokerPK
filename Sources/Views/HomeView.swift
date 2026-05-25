import SwiftUI

struct HomeView: View {
    @State private var viewModel = GameViewModel()
    @State private var adManager = InterstitialAdManager()
    @State private var showSettings = false
    @State private var showModeSelection = false
    @State private var gameStarted = false

    var body: some View {
        ZStack {
            // Background
            Color(red: 0.05, green: 0.20, blue: 0.10)
                .ignoresSafeArea()

            if gameStarted {
                GameView(viewModel: viewModel, adManager: adManager, onExit: {
                    gameStarted = false
                    viewModel.startNewGame()
                })
                .transition(AnyTransition.move(edge: .trailing))
            } else if showModeSelection {
                ModeSelectionView(
                    onSelect: { mode in
                        viewModel.gameMode = mode
                        viewModel.startNewGame()
                        showModeSelection = false
                        withAnimation(.easeInOut(duration: 0.3)) {
                            gameStarted = true
                        }
                    },
                    onClose: {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            showModeSelection = false
                        }
                    }
                )
                .transition(AnyTransition.move(edge: .trailing))
            } else {
                VStack(spacing: 40) {
                    Spacer()

                    // Title
                    VStack(spacing: 8) {
                        Text("🃏")
                            .font(.system(size: 80))
                        Text("JOKER PK")
                            .font(.system(size: 44, weight: .black, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.yellow, .orange],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                        Text("ババ抜きラスト対決")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.6))
                    }

                    Spacer()

                    // Mode indicator
                    HStack(spacing: 6) {
                        Image(systemName: "square.grid.2x2")
                        Text("\(viewModel.choiceCount)択モード")
                    }
                    .font(.callout)
                    .foregroundStyle(.white.opacity(0.7))

                    // Start button → mode selection
                    Button {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            showModeSelection = true
                        }
                    } label: {
                        Text("ゲーム開始")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.8, green: 0.15, blue: 0.15), Color(red: 0.6, green: 0.1, blue: 0.1)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                ),
                                in: RoundedRectangle(cornerRadius: 16)
                            )
                    }
                    .padding(.horizontal, 40)

                    // Settings button
                    Button {
                        showSettings = true
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "gearshape.fill")
                            Text("設定")
                        }
                        .font(.callout)
                        .foregroundStyle(.white.opacity(0.7))
                    }

                    Spacer()
                        .frame(height: 40)
                }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: gameStarted)
        .animation(.easeInOut(duration: 0.3), value: showModeSelection)
        .sheet(isPresented: $showSettings) {
            SettingsView(choiceCount: $viewModel.choiceCount)
        }
        .onAppear {
            ATTManager.requestIfNeeded()
        }
    }
}
