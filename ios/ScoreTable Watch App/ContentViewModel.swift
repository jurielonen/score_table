//
//  ContentViewModel.swift
//  Runner
//
//  Created by Juri Elonen on 13.9.2025.
//


import Foundation
import Combine

class ContentViewModel: ObservableObject {
    // MARK: - Dependencies
    
    private var communicationService: CommunicationService
    
    /// A set of cancellable subscriptions used for Combine publishers to avoid memory leaks.
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initializer
    init(communicationService: CommunicationService = CommunicationService.shared) {
        self.communicationService = communicationService
        setupIncomingMessageListener()
    }
    
    // MARK: - Methods
    
    /// Sets up a listener for incoming messages from the Flutter app.
    private func setupIncomingMessageListener() {
        communicationService.receivedMessagePublisher
            .sink { message in
                // Debug: Print the received message
                print("ContentViewModel received message: \(message)")
            }
            .store(in: &cancellables)
    }
    
    func sendMessage() {
        communicationService.sendMessage(["action":"Hello from watch"]) {result in
            print("Result \(result)")
        }
        
    }
}
