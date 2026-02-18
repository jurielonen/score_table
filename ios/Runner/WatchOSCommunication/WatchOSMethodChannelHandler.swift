//
//  WatchOsMethodChannelHandler.swift
//  Runner
//
//  Created by Juri Elonen on 17.8.2025.
//

import Flutter
import Foundation

class WatchOSMethodChannelHandler {
    // MARK: - Properties
    
    /// The Flutter `MethodChannel` used for WatchOS communication.
    private let methodChannel: FlutterMethodChannel
    
    /// Reference to the `WatchConnectivityHandler` singleton.
    private let connectivityHandler = WatchConnectivityHandler.shared
    
    // MARK: - Initializer
    
    /// Initializes the handler with the specified Flutter `MethodChannel`.
    ///
    /// - Parameter channel: The `FlutterMethodChannel` dedicated to WatchOS communication.
    init(channel: FlutterMethodChannel) {
        self.methodChannel = channel
        setupMethodCallHandler()
        connectivityHandler.setMethodChannel(channel: methodChannel)
    }
    
    // MARK: - Method Call Handling
    
    /// Sets up the Method Channel call handler to manage incoming calls from Flutter.
    private func setupMethodCallHandler() {
        methodChannel.setMethodCallHandler { [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) in
            guard let self = self else {
                result(FlutterError(code: "HANDLER_DEALLOCATED", message: "WatchOSMethodChannelHandler was deallocated", details: nil))
                return
            }
            
            switch call.method {
            case "sendMessage":
                self.handleSendMessage(call: call, result: result)
            case "isWatchReachable":
                self.handleIsWatchReachable(result: result)
            case "getWatchInfo":
                self.handleGetWatchInfo(result: result)
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }
    
    // MARK: - Handler Methods
    
    private func handleSendMessage(call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard let args = call.arguments as? [String: Any] else {
            result(FlutterError(code: "INVALID_ARGUMENT", message: "Expected message as dictionary", details: nil))
            return
        }
        
        print("Successfull call to sendMessage")
        
        connectivityHandler.sendMessageToWatch(args) { sendResult in
            switch sendResult {
            case .success():
                result("Success")
            case .failure(let error):
                let flutterError = FlutterError(code: "MESSAGE_SENDING_FAILED ASDASD",
                                                message: error.localizedDescription,
                                                details: nil)
                result(flutterError)
            }
        }
    }
    
    private func handleIsWatchReachable(result: @escaping FlutterResult) {
        let isReachable = connectivityHandler.isWatchReachable()
        result(isReachable)
    }
    
    private func handleGetWatchInfo(result: @escaping FlutterResult) {
        let watchInfo = connectivityHandler.getWatchInfo()
        result(watchInfo)
    }
}
