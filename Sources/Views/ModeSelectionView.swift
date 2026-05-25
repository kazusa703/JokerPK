import SwiftUI

struct ModeSelectionView: View {
    let onSelect: (GameMode) -> Void
    let onClose: () -> Void

    var body: some View {
        ZStack {
            Color(red: 0.05, green: 0.20, blue: 0.10)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                HStack {
                    Button {
                        onClose()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(.white.opacity(0.75))
                            .frame(width: 44, height: 44)
                    }
                    Spacer()
                }
                .padding(.horizontal, 8)

                VStack(spacing: 8) {
                    Text("モード選択")
                        .font(.system(size: 30, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                    Text("対戦ルールを選んでください")
                        .font(.callout)
                        .foregroundStyle(.white.opacity(0.6))
                }

                Spacer().frame(height: 12)

                VStack(spacing: 16) {
                    ForEach(GameMode.allCases) { mode in
                        Button {
                            onSelect(mode)
                        } label: {
                            modeCard(mode)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)

                Spacer()
            }
            .padding(.top, 8)
        }
    }

    private func modeCard(_ mode: GameMode) -> some View {
        HStack(spacing: 16) {
            Image(systemName: mode.symbol)
                .font(.system(size: 32, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 64, height: 64)
                .background(
                    LinearGradient(
                        colors: gradient(for: mode),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    in: RoundedRectangle(cornerRadius: 16)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(mode.displayName)
                    .font(.system(size: 22, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                Text(mode.subtitle)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.75))
                Text(mode.detail)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.55))
                    .multilineTextAlignment(.leading)
                    .padding(.top, 2)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.callout.weight(.bold))
                .foregroundStyle(.white.opacity(0.4))
        }
        .padding(20)
        .background(.black.opacity(0.4), in: RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(.white.opacity(0.12), lineWidth: 1)
        )
    }

    private func gradient(for mode: GameMode) -> [Color] {
        switch mode {
        case .knockout:
            return [Color(red: 1.0, green: 0.45, blue: 0.1), Color(red: 0.8, green: 0.18, blue: 0.1)]
        case .pk:
            return [Color(red: 0.25, green: 0.55, blue: 0.95), Color(red: 0.12, green: 0.32, blue: 0.7)]
        }
    }
}
