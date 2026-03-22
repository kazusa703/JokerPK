import Foundation

enum GamePhase: Equatable {
    case placeJoker
    case handover
    case guess
    case roundResult
    case gameOver
}

struct RoundResult: Identifiable, Equatable {
    let id = UUID()
    let roundNumber: Int
    let isFirstHalf: Bool
    let attackerIsPlayer1: Bool
    let attackerScored: Bool
}
