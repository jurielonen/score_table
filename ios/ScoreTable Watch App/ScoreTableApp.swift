//
//  ScoreTableApp.swift
//  ScoreTable Watch App
//
//  Created by Juri Elonen on 13.9.2025.
//

import SwiftUI

@main
struct ScoreTable_Watch_AppApp: App {
    @StateObject private var viewModel = LoadingViewModel()
    
    var body: some Scene {
        WindowGroup {
            Group {
                switch connectionVM.connectionStatus {
                case .connected:
                    MatchLoaderView()
                default:
                    CheckConnectionView()
                }
            }
            .environmentObject(connectionVM)
        }
    }
}
