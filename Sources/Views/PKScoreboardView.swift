import SwiftUI

struct PKScoreboardView: View {
    let player1Results: [RoundResult]
    let player2Results: [RoundResult]
    let player1Score: Int
    let player2Score: Int
    let currentRound: Int
    let isFirstHalf: Bool
    let isSuddenDeath: Bool

    var body: some View {
        VStack(spacing: 8) {
            if isSuddenDeath {
                Text("SUDDEN DEATH")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(.red)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 2)
                    .background(.red.opacity(0.2), in: Capsule())
            }

            HStack(spacing: 0) {
                // Player 1 side
                VStack(alignment: .trailing, spacing: 4) {
                    Text("P1")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundStyle(.white.opacity(0.7))
                    HStack(spacing: 4) {
                        ForEach(player1Results) { result in
                            resultMark(scored: result.attackerScored)
                        }
                        // Show pending marker for current half
                        if isFirstHalf {
                            pendingMark()
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .trailing)

                // Score
                VStack(spacing: 2) {
                    Text("Round \(currentRound)")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.5))
                    HStack(spacing: 8) {
                        Text("\(player1Score)")
                            .font(.title)
                            .fontWeight(.black)
                            .foregroundStyle(.white)
                        Text("-")
                            .font(.title2)
                            .foregroundStyle(.white.opacity(0.5))
                        Text("\(player2Score)")
                            .font(.title)
                            .fontWeight(.black)
                            .foregroundStyle(.white)
                    }
                }
                .frame(width: 100)

                // Player 2 side
                VStack(alignment: .leading, spacing: 4) {
                    Text("P2")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundStyle(.white.opacity(0.7))
                    HStack(spacing: 4) {
                        ForEach(player2Results) { result in
                            resultMark(scored: result.attackerScored)
                        }
                        if !isFirstHalf {
                            pendingMark()
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 16)
        .background(.black.opacity(0.4), in: RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }

    private func resultMark(scored: Bool) -> some View {
        ZStack {
            Circle()
                .fill(scored ? Color.red.opacity(0.3) : Color.green.opacity(0.3))
                .frame(width: 28, height: 28)
            Text(scored ? "○" : "×")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(scored ? .red : .green)
        }
    }

    private func pendingMark() -> some View {
        Circle()
            .strokeBorder(.white.opacity(0.3), lineWidth: 1.5)
            .frame(width: 28, height: 28)
    }
}
