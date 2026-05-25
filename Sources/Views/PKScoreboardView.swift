import SwiftUI

struct PKScoreboardView: View {
    let results: [RoundResult]
    let currentRound: Int
    let placerIsPlayer1: Bool
    let phaseIsRoundResult: Bool

    private enum Mark { case hit, miss }

    private struct MatchEntry: Identifiable {
        let id: Int
        let matchNumber: Int
        let p1Mark: Mark?
        let p2Mark: Mark?
    }

    private static let visibleSlots = 5
    private static let nameWidth: CGFloat = 72
    private static let scoreWidth: CGFloat = 30
    private static let rowHeight: CGFloat = 30

    /// Group attempts into "matches": each match = both players have placed once.
    /// matchNumber = (attempt round + 1) / 2
    private var matches: [MatchEntry] {
        var byMatch: [Int: (p1: Mark?, p2: Mark?)] = [:]
        for r in results {
            let matchNum = (r.roundNumber + 1) / 2
            let mark: Mark = r.pickerAvoided ? .miss : .hit
            var entry = byMatch[matchNum] ?? (nil, nil)
            if r.placerIsPlayer1 {
                entry.p1 = mark
            } else {
                entry.p2 = mark
            }
            byMatch[matchNum] = entry
        }
        let currentMatch = (currentRound + 1) / 2
        let maxMatch = max(currentMatch, byMatch.keys.max() ?? 0, 1)
        return (1 ... maxMatch).map { mn in
            let entry = byMatch[mn] ?? (nil, nil)
            return MatchEntry(id: mn, matchNumber: mn, p1Mark: entry.p1, p2Mark: entry.p2)
        }
    }

    /// Always show the latest `visibleSlots` matches (older ones slide off).
    private var visibleMatches: [MatchEntry] {
        let m = matches
        return m.count <= Self.visibleSlots ? m : Array(m.suffix(Self.visibleSlots))
    }

    private var p1Score: Int {
        results.filter { $0.placerIsPlayer1 && !$0.pickerAvoided }.count
    }

    private var p2Score: Int {
        results.filter { !$0.placerIsPlayer1 && !$0.pickerAvoided }.count
    }

    private var currentMatchNumber: Int {
        (currentRound + 1) / 2
    }

    var body: some View {
        let visible = visibleMatches
        let padCount = max(0, Self.visibleSlots - visible.count)
        let currentIdx = visible.firstIndex(where: { $0.matchNumber == currentMatchNumber }) ?? -1
        let pulseEnabled = !phaseIsRoundResult

        VStack(spacing: 4) {
            HStack(spacing: 6) {
                Color.clear.frame(width: Self.nameWidth, height: 14)
                HStack(spacing: 6) {
                    ForEach(visible) { m in
                        Text("\(m.matchNumber)")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundStyle(.white.opacity(0.7))
                            .frame(maxWidth: .infinity)
                    }
                    ForEach(0 ..< padCount, id: \.self) { _ in
                        Text(" ")
                            .font(.system(size: 11))
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal, 10)
                .frame(height: 14)
                Color.clear.frame(width: Self.scoreWidth, height: 14)
            }
            .frame(height: 14)

            playerRow(
                name: "Player 1",
                marks: visible.map(\.p1Mark),
                padCount: padCount,
                accent: .yellow,
                score: p1Score,
                isActive: placerIsPlayer1,
                pulseIndex: placerIsPlayer1 && pulseEnabled ? currentIdx : -1
            )
            playerRow(
                name: "Player 2",
                marks: visible.map(\.p2Mark),
                padCount: padCount,
                accent: .green,
                score: p2Score,
                isActive: !placerIsPlayer1,
                pulseIndex: !placerIsPlayer1 && pulseEnabled ? currentIdx : -1
            )
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 10)
        .background(.black.opacity(0.45), in: RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }

    private func playerRow(
        name: String,
        marks: [Mark?],
        padCount: Int,
        accent: Color,
        score: Int,
        isActive: Bool,
        pulseIndex: Int
    ) -> some View {
        HStack(spacing: 6) {
            Text(name)
                .font(.system(size: 12, weight: .heavy))
                .foregroundStyle(.white)
                .frame(width: Self.nameWidth, alignment: .leading)
                .padding(.horizontal, 8)
                .frame(maxHeight: .infinity)
                .background(Color.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 4))

            HStack(spacing: 0) {
                Rectangle().fill(accent).frame(width: 4)
                HStack(spacing: 6) {
                    ForEach(Array(marks.enumerated()), id: \.offset) { idx, mark in
                        markView(mark, accent: accent, isCurrent: idx == pulseIndex && mark == nil)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    ForEach(0 ..< padCount, id: \.self) { _ in
                        markView(nil, accent: accent, isCurrent: false)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
                .padding(.horizontal, 10)
                Rectangle().fill(accent).frame(width: 4)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.black.opacity(0.85), in: RoundedRectangle(cornerRadius: 4))
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .strokeBorder(isActive ? accent : Color.clear, lineWidth: 1.5)
            )

            Text("\(score)")
                .font(.system(size: 16, weight: .black, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: Self.scoreWidth)
                .frame(maxHeight: .infinity)
                .background(Color.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 4))
        }
        .frame(height: Self.rowHeight)
    }

    @ViewBuilder
    private func markView(_ mark: Mark?, accent: Color, isCurrent: Bool) -> some View {
        switch mark {
        case .hit:
            Image(systemName: "circle.fill")
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(.white)
        case .miss:
            Image(systemName: "xmark")
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(.white)
        case .none:
            if isCurrent {
                PulsingMarker(color: accent)
            } else {
                Circle()
                    .stroke(.white.opacity(0.2), style: StrokeStyle(lineWidth: 1, dash: [2, 2]))
                    .frame(width: 10, height: 10)
            }
        }
    }
}

private struct PulsingMarker: View {
    let color: Color
    @State private var pulse = false

    var body: some View {
        Circle()
            .stroke(color, lineWidth: 2)
            .frame(width: 18, height: 18)
            .opacity(pulse ? 1.0 : 0.35)
            .scaleEffect(pulse ? 1.0 : 0.85)
            .onAppear {
                withAnimation(.easeInOut(duration: 0.7).repeatForever(autoreverses: true)) {
                    pulse = true
                }
            }
    }
}
