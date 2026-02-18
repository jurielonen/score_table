//
//  MatchView.swift
//  Runner
//
//  Created by Juri Elonen on 5.10.2025.
//

import SwiftUI

struct MatchLoaderView: View {
    @ObservedObject var viewModel = MatchViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                VStack(spacing: 8) {
                    Text("Loading match…")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            } else if let match = viewModel.match {
                MatchView(
                    match: match,
                    onPressed: { (action) -> Void in
                        viewModel.updateMatch(action: action)
                    }
                )
            } else if let error = viewModel.errorMessage {
                VStack(spacing: 8) {
                    Text("Failed to load")
                        .font(.headline)
                    Text(error)
                        .font(.caption2)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                    Button("Retry") {
                        viewModel.fetchMatch()
                    }
                    .font(.caption2)
                    .buttonStyle(.bordered)
                }
                .padding()
            } else {
                VStack(spacing: 8) {
                    Text("No match")
                        .font(.headline)
                    Button("Load") {
                        viewModel.fetchMatch()
                    }
                    .font(.caption2)
                    .buttonStyle(.bordered)
                }
                .padding()
            }
        }.onAppear { viewModel.fetchIfNeeded() }
    }
}

#Preview {
    MatchLoaderView()
}
