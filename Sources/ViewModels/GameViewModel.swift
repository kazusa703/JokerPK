import Foundation
import SwiftUI

@Observable
final class GameViewModel {
    // MARK: - Settings

    var choiceCount: Int = 2

    // MARK: - Game State

    var phase: GamePhase = .placeJoker
    var currentRound: Int = 1
    var isFirstHalf: Bool = true
    var jokerPosition: Int = 0
    var results: [RoundResult] = []
    var lastPickedJoker: Bool = false
    var showInterstitialTrigger: Bool = false

    /// Player 1 attacks in first half, Player 2 attacks in second half
    var attackerName: String {
        isFirstHalf ? "Player 1" : "Player 2"
    }

    var defenderName: String {
        isFirstHalf ? "Player 2" : "Player 1"
    }

    // MARK: - Scores

    var player1Score: Int {
        results.filter { ($0.attackerIsPlayer1 && $0.attackerScored) || (!$0.attackerIsPlayer1 && !$0.attackerScored) }.count
    }

    var player2Score: Int {
        results.filter { (!$0.attackerIsPlayer1 && $0.attackerScored) || ($0.attackerIsPlayer1 && !$0.attackerScored) }.count
    }

    var player1Results: [RoundResult] {
        results.filter { $0.attackerIsPlayer1 }
    }

    var player2Results: [RoundResult] {
        results.filter { !$0.attackerIsPlayer1 }
    }

    // MARK: - Actions

    func startNewGame() {
        phase = .placeJoker
        currentRound = 1
        isFirstHalf = true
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
            isFirstHalf: isFirstHalf,
            attackerIsPlayer1: isFirstHalf,
            attackerScored: pickedJoker
        )
        results.append(result)
        phase = .roundResult
    }

    func proceedToNext() {
        if isFirstHalf {
            // Move to second half
            isFirstHalf = false
            phase = .placeJoker
        } else {
            // Check if game should end (PK rules)
            if shouldEndGame() {
                phase = .gameOver
                showInterstitialTrigger = true
            } else {
                // Next round
                currentRound += 1
                isFirstHalf = true
                phase = .placeJoker

                // Show interstitial every 3 rounds
                if currentRound % 3 == 1, currentRound > 1 {
                    showInterstitialTrigger = true
                }
            }
        }
    }

    // MARK: - PK Rules

    private func shouldEndGame() -> Bool {
        // After completing both halves of a round
        guard !isFirstHalf || results.count >= 2 else { return false }

        let completedRounds = currentRound

        // Basic PK: After 5 rounds, if scores differ → game over
        if completedRounds >= 5 && player1Score != player2Score {
            return true
        }

        // Early termination: if one player can't catch up even if they win all remaining
        if completedRounds < 5 {
            let remainingRounds = 5 - completedRounds
            if abs(player1Score - player2Score) > remainingRounds {
                return true
            }
        }

        // Sudden death: after round 5, if scores differ after a complete round
        if completedRounds > 5 && player1Score != player2Score {
            return true
        }

        return false
    }

    var winnerName: String? {
        if player1Score > player2Score {
            return "Player 1"
        } else if player2Score > player1Score {
            return "Player 2"
        }
        return nil
    }

    var isSuddenDeath: Bool {
        currentRound > 5
    }
}
