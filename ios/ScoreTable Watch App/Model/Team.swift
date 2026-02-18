//
//  Team.swift
//  Runner
//
//  Created by Juri Elonen on 11.1.2026.
//

struct Team: Equatable, JSONParsable {
    let id: String
    let name: String
    let players: [Player]
}
