//
//  LoadingViewModel.swift
//  Runner
//
//  Created by Juri Elonen on 17.1.2026.
//

import Combine
import Foundation

class LoadingViewModel: ObservableObject {
    private let appCommunicationManager: AppSpecificCommunicationManager

    private var cancellables: Set<AnyCancellable> = []

    @Published var currentMatch: Match?

    @Published var errorMessage: String?

    @Published var navigationDestination: AppDestination? = nil

    init(appCommunicationManager: AppSpecificCommunicationManager = .shared) {
        self.appCommunicationManager = appCommunicationManager
        setupBindings()
    }

    private func setupBindings() {
        appCommunicationManager.matchPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] match in
                self?.currentMatch = match
            }
            .store(in: &cancellables)

        appCommunicationManager.noActiveMatchPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] in
                self?.currentMatch = nil

                self?.navigationDestination = .home
            }
            .store(in: &cancellables)
    }
    
    func fetchCurrentMatch(){
        appCommunicationManager.getCurrentMatch() { result in
            switch result {
            case .success(let match):
                self.currentMatch = match
                self.navigationDestination = .match(match)
            case .failure(let error):
                self.currentMatch = nil
                self.errorMessage = "Failed to fetch match: \(error)"
            }
        }
    }

}
