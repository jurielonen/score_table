//
//  WatchConnectivityError.swift
//  Runner
//
//  Created by Juri Elonen on 17.8.2025.
//

enum WatchConnectivityError: Error {
    case watchNotReachable
    case messageSendingFailed(String)
    case unknownError
}
