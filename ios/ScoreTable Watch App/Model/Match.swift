//
//  Match.swift
//  Runner
//
//  Created by Juri Elonen on 5.10.2025.
//

// Match.swift (new file)

import Foundation

struct Match: Equatable, JSONParsable {
    let homeTeam: Team
    let awayTeam: Team
    let homeScore: Int
    let awayScore: Int
    let status: WinnerStatus
}
