import Foundation

enum GamePhase: Equatable {
    case placeJoker
    case handover
    case guess
    case roundResult
    case gameOver
}

enum GameMode: String, CaseIterable, Identifiable {
    case knockout
    case pk

    var id: String {
        rawValue
    }

    var displayName: String {
        switch self {
        case .knockout: "ノックアウト"
        case .pk: "PK戦"
        }
    }

    var subtitle: String {
        switch self {
        case .knockout: "差がついた瞬間に決着"
        case .pk: "サッカーと同じ5マッチ勝負"
        }
    }

    var detail: String {
        switch self {
        case .knockout:
            "毎マッチで先攻/後攻が1回ずつ攻撃。結果が分かれたら即決着。両方成功・両方失敗なら次マッチへ。"
        case .pk:
            "5マッチで先攻/後攻が交互に攻撃。差が確定した時点で終了。5マッチ後同点ならサドンデス。"
        }
    }

    var symbol: String {
        switch self {
        case .knockout: "bolt.fill"
        case .pk: "soccerball"
        }
    }
}

struct RoundResult: Identifiable, Equatable {
    let id = UUID()
    let roundNumber: Int
    let placerIsPlayer1: Bool
    let pickerAvoided: Bool
}
