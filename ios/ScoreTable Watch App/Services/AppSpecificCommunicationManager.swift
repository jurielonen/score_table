import Combine
import Foundation

//
//  ConnectivityManager.swift
//  Runner
//
//  Created by Juri Elonen on 20.9.2025.
//

class AppSpecificCommunicationManager {
    static let shared = AppSpecificCommunicationManager()

    let matchPublisher = PassthroughSubject<Match, Never>()
    let noActiveMatchPublisher = PassthroughSubject<Void, Never>()

    private let communicationService: CommunicationService
    private var cancellables = Set<AnyCancellable>()

    init(communicationService: CommunicationService = .shared) {
        self.communicationService = communicationService
        setupBindings()
    }

    private func setupBindings() {
        communicationService.receivedMessagePublisher
            .sink { [weak self] message in
                self?.handleAppSpecificMessages(message: message)
            }
            .store(in: &cancellables)
    }

    private func handleAppSpecificMessages(message: [String: Any]) {
        guard let action = message["action"] as? String else { return }

        switch action {
        case "matchUpdate":
            do {
                let match = try parseMatch(message)
                matchPublisher.send(match)
            } catch {
                print("Failure converting dictionary to Match: \(error)")
            }

        case "noActiveMatch":
            noActiveMatchPublisher.send(())
        default:
            print("Unknown message \(message)")
            break
        }
    }

    private func parseMatch(_ dictionary: [String: Any]) throws -> Match {
        if let dict = dictionary["match"] as? [String: Any] {
            return try Match.from(dictionary: dict)
        }
        throw CommunicationError.invalidResponse(
            "Missing or malformed payload"
        )
    }

    func getCurrentMatch(completion: @escaping (Result<Match, Error>) -> Void) {
        let message: [String: Any] = ["action": "getCurrentMatch"]

        // Remove explicit generic specialization; rely on inference.
        communicationService.sendMessage(
            message
        ) { result in
            switch result {
            case .success(let response):
                do {
                    let match = try self.parseMatch(response)
                    completion(.success(match))
                } catch {
                    completion(.failure(error))
                }
                break
            case .failure(let error):
                completion(.failure(error))
            }
        }

    }

    func updateMatch(
        action: UpdateScoreAction,
        completion: @escaping (Result<Match, Error>) -> Void
    ) {
        let message: [String: Any] = [
            "action": "updateMatch", "update": action.rawValue,
        ]

        communicationService.sendMessage(
            message
        ) { result in
            switch result {
            case .success(let response):
                do {
                    let match = try self.parseMatch(response)
                    completion(.success(match))
                } catch {
                    completion(.failure(error))
                }
                break
            case .failure(let error):
                completion(.failure(error))
            }
        }

    }

    /*let connectionStatusPublisher = PassthroughSubject<
        ConnectionStatus, Never
    >()
    
    private override init() {
        super.init()
        setupWatchConnectivity()
    }
    
    private func setupWatchConnectivity() {
        print("isSupported \(WCSession.isSupported())")
        if WCSession.isSupported() {
            WCSession.default.delegate = self
            WCSession.default.activate()
        }
    }
    
    func checkConnection() {
        updateConnectionStatus()
    }
    
    private func updateConnectionStatus() {
        print("Checking watch connectivity...")
        let isReachable = WCSession.default.isReachable
        let activationState = WCSession.default.activationState
    
        print(
            "isReachable: \(isReachable) | activationState: \(activationState)"
        )
        let status: ConnectionStatus
        switch activationState {
        case .notActivated:
            status = .notReachable
        case .inactive:
            status = .notReachable
        case .activated:
            if isReachable {
                status = .connected
            } else {
                status = .notReachable
            }
        @unknown default:
            status = .notReachable
        }
    
        connectionStatusPublisher.send(status)
    }
    
    func sendMessage<T>(
        message: [String: Any],
        completion: @escaping (Result<T, Error>) -> Void,
        parser: @escaping ([String: Any]) throws -> T
    ) {
        guard WCSession.default.isReachable else {
            DispatchQueue.main.async {
                completion(.failure(CommunicationError.notReachable))
            }
            return
        }
    
        WCSession.default.sendMessage(
            message,
            replyHandler: { reply in
                // Parse on a background queue if needed, then return on main.
                var result: Result<T, Error>
                if let errorString = reply["error"] as? String {
                    result = .failure(
                        CommunicationError.invalidResponse(errorString)
                    )
                } else {
                    do {
    
                        let parsed: T = try parser(reply)
                        result = .success(parsed)
                    } catch {
                        result = .failure(
                            CommunicationError.invalidResponse(
                                "Missing or malformed payload"
                            )
                        )
                    }
                }
                DispatchQueue.main.async { completion(result) }
            },
            errorHandler: { error in
                DispatchQueue.main.async { completion(.failure(error)) }
            }
        )
    }
    
    func fetchMatches(completion: @escaping (Result<Match, Error>) -> Void) {
        guard WCSession.default.isReachable else {
            DispatchQueue.main.async {
                completion(.failure(CommunicationError.notReachable))
            }
            return
        }
    
        let message: [String: Any] = ["action": "getMatch"]
    
        // Remove explicit generic specialization; rely on inference.
        sendMessage(
            message: message,
            completion: completion,
            parser: { dictionary in
                if let dict = dictionary["match"] as? [String: Any] {
                    return try Match.from(dictionary: dict)
                }
                throw CommunicationError.invalidResponse(
                    "Missing or malformed payload in fetchMatches"
                )
            }
        )
    }
    
    func updateMatch(
        action: UpdateScoreAction,
        completion: @escaping (Result<Match, Error>) -> Void
    ) {
        guard WCSession.default.isReachable else {
            DispatchQueue.main.async {
                completion(.failure(CommunicationError.notReachable))
            }
            return
        }
    
        let message: [String: Any] = [
            "action": "updateMatch", "update": action.rawValue,
        ]
    
        sendMessage(
            message: message,
            completion: completion,
            parser: { dictionary in
                if let dict = dictionary["match"] as? [String: Any] {
                    return try Match.from(dictionary: dict)
                }
                throw CommunicationError.invalidResponse(
                    "Missing or malformed payload in updateMatch"
                )
            }
        )
    }*/
}

// MARK: - WCSessionDelegate
/*extension ConnectivityManager: WCSessionDelegate {
    func session(
        _ session: WCSession,
        activationDidCompleteWith activationState: WCSessionActivationState,
        error: Error?
    ) {
        if let error = error {
            print("WCSession activation failed: \(error.localizedDescription)")
        }

        DispatchQueue.main.async {
            self.updateConnectionStatus()
        }
    }

    func sessionReachabilityDidChange(_ session: WCSession) {
        DispatchQueue.main.async {
            self.updateConnectionStatus()
        }
    }

    /// Receives a message from the iOS app and publishes it to subscribers.
    ///
    /// This delegate method is called when the WatchOS app receives a message from the iOS app via `WCSession.sendMessage`.
    /// It publishes the received message to the `receivedMessagePublisher`, allowing any observers  to handle the message accordingly.
    ///
    /// - Parameters:
    ///   - session: The `WCSession` instance that received the message.
    ///   - message: The message dictionary sent from the iOS app.
    func session(_ session: WCSession, didReceiveMessage message: [String: Any])
    {
        print("CommunicationService received message from iOS app: \(message)")
    }

    /// Receives a message from the iOS app with a reply handler and publishes it to subscribers.
    ///
    /// This delegate method is called when the WatchOS app receives a message from the iOS app via `WCSession.sendMessage(_:replyHandler:)`.
    /// It publishes the received message to the `receivedMessagePublisher`, allowing any observers to handle the message accordingly. Additionally, it can
    /// handle replying back to the iOS app if necessary.
    ///
    /// - Parameters:
    ///   - session: The `WCSession` instance that received the message.
    ///   - message: The message dictionary sent from the iOS app.
    ///   - replyHandler: A closure to send a reply back to the iOS app.
    func session(
        _ session: WCSession,
        didReceiveMessage message: [String: Any],
        replyHandler: @escaping ([String: Any]) -> Void
    ) {
        print(
            "CommunicationService received message with reply from iOS app: \(message)"
        )

        // Prepare and send a reply back to the iOS app.
        // For example, acknowledge receipt:
        let response: [String: Any] = ["status": "Message received"]
        replyHandler(response)
    }
}*/
