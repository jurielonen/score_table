//
//  TeamColumn.swift
//  Runner
//
//  Created by Juri Elonen on 11.1.2026.
//

import SwiftUI

struct TeamColumn: View {
    var team: Team
    var score: Int
    var onPressed: () -> ()
    
    var body: some View {
        Button(action: self.onPressed) {
            VStack(spacing: 8) {
                Text(team.name)
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .minimumScaleFactor(0.8)
                Text("\(score)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
            }
        }.buttonBorderShape(.roundedRectangle)
    }
}

#Preview {
    TeamColumn(team: Team(id: "1", name: "Team 1", players: [Player(id: "1", name: "Anya")]), score: 1, onPressed: { })
}
