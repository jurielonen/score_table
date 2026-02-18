//
//  WatchConnectivityHandler.swift
//  Runner
//
//  Created by Juri Elonen on 17.8.2025.
//

import WatchConnectivity
import Flutter

/// `WatchConnectivityHandler` is a singleton class responsible for managing
/// communication between the iOS Flutter app and the WatchOS companion app.
/// It utilizes Apple's Watch Connectivity framework to send and receive messages,
/// and bridges these messages to Flutter via a `MethodChannel`.
class WatchConnectivityHandler: NSObject, WCSessionDelegate {
    
    // MARK: - Properties
    
    /// The shared instance of `WatchConnectivityHandler` to ensure a single
    /// point of communication throughout the app lifecycle.
    static let shared = WatchConnectivityHandler()
    
    /// The Flutter `MethodChannel` used to communicate with the Dart side of the app.
    /// This channel is set by the AppDelegate and is used to send messages received
    /// from the WatchOS app to Flutter.
    private var channel: FlutterMethodChannel?
    
    /// A flag indicating whether the WCSession has been activated.
    private var isSessionActivated = false
    
    // MARK: - Initializer
    
    /// A private initializer to enforce the singleton pattern.
    /// It sets up the Watch Connectivity session upon initialization.
    private override init() {
        super.init()
        setupSession()
    }
    
    // MARK: - Session Setup
    
    /// Configures and activates the `WCSession` if supported.
    /// Sets the `WatchConnectivityHandler` as the session's delegate to handle
    /// incoming messages and session state changes.
    private func setupSession() {
        guard WCSession.isSupported() else {
            print("Watch Connectivity is not supported on this device.")
            return
        }
        
        let session = WCSession.default
        session.delegate = self
        session.activate()
    }
    
    // MARK: - Method Channel Configuration
    
    /// Associates the provided `FlutterMethodChannel` with this handler.
    /// This allows the handler to send messages to the Flutter side when
    /// messages are received from the WatchOS app.
    ///
    /// - Parameter channel: The `FlutterMethodChannel` to be set for communication.
    func setMethodChannel(channel: FlutterMethodChannel) {
        self.channel = channel
    }
    
    
    // MARK: - Message Sending
    
    /// Sends a message to the WatchOS app without expecting a reply.
    ///
    /// - Parameters:
    ///   - message: A dictionary containing the data to send.
    ///   - completion: A closure to handle the result.
    func sendMessageToWatch(_ message: [String: Any], completion: @escaping (Result<Void, Error>) -> Void) {
        guard WCSession.default.isReachable else {
            print("iOS app is not reachable. Cannot send message to WatchOS app.")
            completion(.failure(WatchConnectivityError.watchNotReachable))
            return
        }
        
        WCSession.default.sendMessage(message, replyHandler: { response in
            // Handle any response from WatchOS app if needed
            print("Received reply from WatchOS app: \(response)")
            completion(.success(()))
        }, errorHandler: { error in
            print("Error sending message to WatchOS app: \(error.localizedDescription)")
            completion(.failure(error))
        })
    }
    
    
    
    // MARK: - WCSessionDelegate Methods
    
    /// Called when the session activation state changes.
    /// Useful for handling different session states if needed.
    ///
    /// - Parameters:
    ///   - session: The `WCSession` object.
    ///   - activationState: The new activation state of the session.
    ///   - error: An error object if activation failed, otherwise `nil`.
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        if let error = error {
            print("WCSession activation failed with error: \(error.localizedDescription)")
            return
        }
        isSessionActivated = true
        print("WCSession activated with state: \(activationState.rawValue)")
    }
    
    /// Handles the receipt of a message from the WatchOS app without a reply handler.
    /// When a message is received, it invokes a method on the Flutter side
    /// to pass the message data to Dart.
    ///
    /// - Parameters:
    ///   - session: The `WCSession` object.
    ///   - message: The message dictionary sent from the WatchOS app.
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        print("Received message from Watch: \(message)")
        // Ensure that the channel is set before invoking methods.
        guard let channel = channel else {
            print("Flutter MethodChannel is not set. Unable to forward message.")
            return
        }
        // Invoke a method on the Flutter side with the received message.
        channel.invokeMethod("receivedMessageFromWatch", arguments: message)
    }
    
    /// Handles the receipt of a message from the WatchOS app with a reply handler.
    /// Use this to support request/response flows from the watch (e.g., fetching match data).
    func session(_ session: WCSession, didReceiveMessage message: [String : Any], replyHandler: @escaping ([String : Any]) -> Void) {
        print("Received message with reply from Watch: \(message)")
        
        guard let action = message["action"] as? String else {
            replyHandler(["error": "Missing 'action'"])
            return
        }
        
        switch action {
        case "getMatch":
            // Ask Flutter side for the current match; reply back to the watch.
            fetchMatchFromFlutter(replyHandler: replyHandler)
        default:
            replyHandler(["error": "Unknown action '\(action)'"])
        }
    }
    
    /// Called when the reachability of the paired device changes.
    /// Can be used to update UI or handle connectivity changes as needed.
    ///
    /// - Parameter session: The `WCSession` object.
    func sessionReachabilityDidChange(_ session: WCSession) {
        print("Session reachability changed: \(session.isReachable)")
        // Optionally notify Flutter about the change in reachability.
        channel?.invokeMethod("watchReachabilityChanged", arguments: ["isReachable": session.isReachable])
    }
    
    /// Called when the paired Watch becomes inactive.
    /// Typically used to handle session deactivation.
    ///
    /// - Parameter session: The `WCSession` object.
    func sessionDidBecomeInactive(_ session: WCSession) {
        print("WCSession did become inactive.")
    }
    
    /// Called when the paired Watch deactivates the session.
    /// Can be used to clean up resources or reset the session if necessary.
    ///
    /// - Parameter session: The `WCSession` object.
    func sessionDidDeactivate(_ session: WCSession) {
        print("WCSession did deactivate.")
        // Reactivate the session if needed.
        session.activate()
    }
    
    /// Handle any changes to the watch's state.
    /// This method can be used to respond to changes such as the watch being turned on or off.
    ///
    /// - Parameter session: The `WCSession` object.
    func sessionWatchStateDidChange(_ session: WCSession) {
        // Implement if needed.
        print("Watch state changed.")
    }
    
    
    // MARK: - Additional Helper Methods
    
    /// Checks if the Watch is currently reachable.
    ///
    /// - Returns: A Boolean indicating the reachability of the Watch.
    func isWatchReachable() -> Bool {
        return WCSession.default.isReachable
    }
    
    /// Retrieves the current paired Watch's information.
    ///
    /// - Returns: A dictionary containing the Watch's state information.
    func getWatchInfo() -> [String: Any] {
        let isInstalled = WCSession.default.isWatchAppInstalled
        let isReachable = WCSession.default.isReachable
        return ["isInstalled": isInstalled, "isReachable": isReachable]
    }
}

// MARK: - Private
private extension WatchConnectivityHandler {
    /// Ask Flutter for the current match and reply to the watch.
    /// Expects the Flutter side to return a dictionary like:
    /// ["homeTeam": String, "awayTeam": String, "homeScore": Int, "awayScore": Int, "status": String?]
    func fetchMatchFromFlutter(replyHandler: @escaping ([String: Any]) -> Void) {
        guard let channel = channel else {
            replyHandler(["error": "Flutter MethodChannel not set"])
            return
        }
        
        // Flutter engine APIs are safest on the main thread.
        DispatchQueue.main.async {
            channel.invokeMethod("getMatch", arguments: nil) { result in
                if let error = result as? FlutterError {
                    replyHandler(["error": error.message ?? "FlutterError"])
                } else if result is NSNull {
                    replyHandler(["error": "No match available"])
                } else if let matchDict = result as? [String: Any] {
                    replyHandler(["match": matchDict])
                } else {
                    replyHandler(["error": "Invalid match payload from Flutter"])
                }
            }
        }
    }
}
