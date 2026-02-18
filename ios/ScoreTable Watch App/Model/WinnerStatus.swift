//
//  WinnerStatus.swift
//  Runner
//
//  Created by Juri Elonen on 5.10.2025.
//

enum WinnerStatus: String, Codable {
    case none
    case team1
    case team2

    var isWinner: Bool {
        switch self {
        case .none: return false
        case .team1, .team2: return true
        }
    }

    var isTeam1: Bool {
        switch self {
        case .none, .team2: return false
        case .team1: return true
        }
    }

    var isTeam2: Bool {
        switch self {
        case .none, .team1: return false
        case .team2: return true
        }
    }
}
