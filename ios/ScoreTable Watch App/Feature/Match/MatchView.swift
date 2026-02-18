//
//  MatchView.swift
//  Runner
//
//  Created by Juri Elonen on 11.1.2026.
//

import SwiftUI

struct MatchView: View {
    var match: Match
    var onPressed: (UpdateScoreAction) -> Void

    var body: some View {
        HStack(spacing: 8) {
            TeamColumn(
                team: match.homeTeam,
                score: match.homeScore,
                onPressed: {
                    self.onPressed(UpdateScoreAction.addPointToFirstTeam)
                }
            )
            Text("-")
                .font(.system(size: 20, weight: .semibold))
            TeamColumn(
                team: match.awayTeam,
                score: match.awayScore,
                onPressed: {
                    self.onPressed(UpdateScoreAction.addPointToSecondTeam)
                }
            )
        }
        .padding()
    }
}

#Preview {
    MatchView(
        match: Match(
            homeTeam: Team(
                id: "1",
                name: "Team 1",
                players: [Player(id: "1", name: "Anya")]
            ),
            awayTeam: Team(
                id: "2",
                name: "Team 2",
                players: [Player(id: "2", name: "Enya")]
            ),
            homeScore: 3,
            awayScore: 2,
            status: WinnerStatus.none
        ),
        onPressed: { (action) -> Void in print("ASD") }
    )
}
