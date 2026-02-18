//
//  MatchesViewModel.swift
//  Runner
//
//  Created by Juri Elonen on 5.10.2025.
//

import Combine
import Foundation

final class MatchViewModel: ObservableObject {
    @Published var match: Match?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let communicationManager: ConnectivityManagerProtocol

    init(
        match: Match? = nil,
        isLoading: Bool = false,
        errorMessage: String? = nil,
        communicationManager: ConnectivityManagerProtocol = ConnectivityManager
            .shared
    ) {
        self.match = match
        self.isLoading = isLoading
        self.errorMessage = errorMessage
        self.communicationManager = communicationManager
    }

    func fetchIfNeeded() {
        if match == nil && !isLoading {
            fetchMatch()
        }
    }

    func fetchMatch() {
        isLoading = true
        errorMessage = nil

        communicationManager.fetchMatches { result in
            switch result {
            case .success(let match):
                self.match = match
                self.errorMessage = nil
            case .failure(let error):
                print("Error fetching match: \(error.localizedDescription)")
                self.errorMessage =
                    "Failed to fetch match: \(error.localizedDescription)"
            }
            self.isLoading = false
        }
    }

    func updateMatch(action: UpdateScoreAction) {
        isLoading = true
        errorMessage = nil
        
        communicationManager.updateMatch(action: action) { result in
            switch result {
            case .success(let match):
                self.match = match
                self.errorMessage = nil
            case .failure(let error):
                print("Error fetching match: \(error.localizedDescription)")
                self.errorMessage =
                    "Failed to fetch match: \(error.localizedDescription)"
            }
            self.isLoading = false
        }
    }
}
