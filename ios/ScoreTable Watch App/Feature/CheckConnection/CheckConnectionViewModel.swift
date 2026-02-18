//
//  ContentViewModel.swift
//  Runner
//
//  Created by Juri Elonen on 13.9.2025.
//

import Combine
import Foundation

class CheckConnectionViewModel: ObservableObject {
    @Published var connectionStatus: ConnectionStatus = .checking
    @Published var isRetrying = false

    private let connectivityManager: CommunicationService
    private var cancellables = Set<AnyCancellable>()

    init(
        connectivityManager: CommunicationService = CommunicationService
            .shared
    ) {
        self.connectivityManager = connectivityManager
        setupBindings()
        checkConnection()
    }

    private func setupBindings() {
        connectivityManager.reachabilityPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] status in
                self?.connectionStatus = status
            }
            .store(in: &cancellables)
    }

    func checkConnection() {
        connectivityManager.checkConnectionStatus()
    }

    func retryConnection() {
        isRetrying = true

        // Simulate retry delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            self?.connectivityManager.checkConnectionStatus()
            self?.isRetrying = false
        }
    }
}
