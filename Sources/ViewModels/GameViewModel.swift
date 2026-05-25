import Foundation
import SwiftUI

@Observable
final class GameViewModel {
    // MARK: - Settings

    var choiceCount: Int = 2
    var gameMode: GameMode = .knockout

    // MARK: - Game State

    var phase: GamePhase = .placeJoker
    var currentRound: Int = 1
    var placerIsPlayer1: Bool = true
    var jokerPosition: Int = 0
    var results: [RoundResult] = []
    var lastPickedJoker: Bool = false
    var showInterstitialTrigger: Bool = false

    var placerName: String {
        placerIsPlayer1 ? "Player 1" : "Player 2"
    }

    var pickerName: String {
        placerIsPlayer1 ? "Player 2" : "Player 1"
    }

    var player1Score: Int {
        results.filter { $0.placerIsPlayer1 && !$0.pickerAvoided }.count
    }

    var player2Score: Int {
        results.filter { !$0.placerIsPlayer1 && !$0.pickerAvoided }.count
    }

    /// Match number for display: ceil(results / 2). Each match = both players have placed once.
    var matchCount: Int {
        max(1, (results.count + 1) / 2)
    }

    // MARK: - Actions

    func startNewGame() {
        phase = .placeJoker
        currentRound = 1
        placerIsPlayer1 = true
        jokerPosition = 0
        results = []
        lastPickedJoker = false
    }

    func placeJoker(at position: Int) {
        jokerPosition = position
        phase = .handover
    }

    func proceedToGuess() {
        phase = .guess
    }

    func makeGuess(position: Int) {
        let pickedJoker = position == jokerPosition
        lastPickedJoker = pickedJoker

        let result = RoundResult(
            roundNumber: currentRound,
            placerIsPlayer1: placerIsPlayer1,
            pickerAvoided: !pickedJoker
        )
        results.append(result)
        phase = .roundResult
    }

    func proceedToNext() {
        if isGameOver() {
            phase = .gameOver
            showInterstitialTrigger = true
            return
        }

        placerIsPlayer1.toggle()
        currentRound += 1
        phase = .placeJoker

        // Show interstitial every 5 attempts to break up sessions.
        if currentRound % 5 == 1, currentRound > 1 {
            showInterstitialTrigger = true
        }
    }

    // MARK: - Win Condition

    private func isGameOver() -> Bool {
        let attempts = results.count
        guard attempts > 0 else { return false }

        switch gameMode {
        case .knockout:
            // Decide only when both players have placed in this match.
            guard attempts % 2 == 0 else { return false }
            let last2 = Array(results.suffix(2))
            let p1Scored = last2.first(where: { $0.placerIsPlayer1 }).map { !$0.pickerAvoided } ?? false
            let p2Scored = last2.first(where: { !$0.placerIsPlayer1 }).map { !$0.pickerAvoided } ?? false
            return p1Scored != p2Scored

        case .pk:
            let p1 = player1Score
            let p2 = player2Score
            let p1Attacks = results.filter { $0.placerIsPlayer1 }.count
            let p2Attacks = results.filter { !$0.placerIsPlayer1 }.count
            let p1Remaining = max(0, 5 - p1Attacks)
            let p2Remaining = max(0, 5 - p2Attacks)

            // Mathematically decided within the 5-match regulation.
            if p1 > p2 + p2Remaining { return true }
            if p2 > p1 + p1Remaining { return true }

            // Sudden death after both have completed 5 attempts: decide at end of each extra match.
            if p1Attacks >= 5, p2Attacks >= 5, attempts % 2 == 0, p1 != p2 {
                return true
            }
            return false
        }
    }

    var winnerName: String? {
        guard phase == .gameOver else { return nil }
        if player1Score > player2Score { return "Player 1" }
        if player2Score > player1Score { return "Player 2" }
        return nil
    }

    var loserName: String? {
        guard let w = winnerName else { return nil }
        return w == "Player 1" ? "Player 2" : "Player 1"
    }
}
