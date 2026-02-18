//
//  ContentView.swift
//  ScoreTable Watch App
//
//  Created by Juri Elonen on 13.9.2025.
//

import SwiftUI

struct CheckConnectionView: View {
    @EnvironmentObject var viewModel: CheckConnectionViewModel

    var body: some View {
        VStack(spacing: 20) {
            // Connection Status Icon
            Image(systemName: viewModel.connectionStatus.iconName)
                .font(.system(size: 50))
                .foregroundColor(viewModel.connectionStatus.iconColor)
                .rotationEffect(.degrees(viewModel.isRetrying ? 360 : 0))
                .animation(
                    .easeInOut(duration: 1).repeatWhile(viewModel.isRetrying),
                    value: viewModel.isRetrying
                )

            // Status Message (show "connected" when connected)
            Text(
                viewModel.connectionStatus == .connected
                    ? "connected" : viewModel.connectionStatus.message
            )
            .font(.headline)
            .multilineTextAlignment(.center)
            .padding(.horizontal)

            // Retry Button (shown when not connected)
            if viewModel.connectionStatus.canRetryConnection {
                Button(action: viewModel.retryConnection) {
                    Label("Retry", systemImage: "arrow.clockwise")
                        .font(.caption)
                }
                .buttonStyle(.bordered)
                .disabled(viewModel.isRetrying)
            }
        }
        .padding()
    }
}

// MARK: - Animation Extension
extension Animation {
    func repeatWhile(_ condition: Bool) -> Animation {
        condition ? self.repeatForever(autoreverses: false) : .default
    }
}

#Preview {
    CheckConnectionView()
        .environmentObject(CheckConnectionViewModel())
}
