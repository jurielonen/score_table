//
//  ConnectionStatus.swift
//  Runner
//
//  Created by Juri Elonen on 20.9.2025.
//
import SwiftUI

// MARK: - Connection Status
enum ConnectionStatus {
    case checking
    case connected
    case notPaired
    case notReachable
    case watchAppNotInstalled
    case notActivated
    
    var message: String {
        switch self {
        case .checking:
            return "Checking connection..."
        case .connected:
            return "Connected to iPhone"
        case .notPaired:
            return "iPhone not paired"
        case .notReachable:
            return "iPhone not reachable"
        case .watchAppNotInstalled:
            return "Companion app not installed"
        case .notActivated:
            return "Connection not activated"
        }
    }
    
    var iconName: String {
        switch self {
        case .checking:
            return "arrow.triangle.2.circlepath"
        case .connected:
            return "checkmark.circle.fill"
        case .notPaired, .notReachable, .watchAppNotInstalled, .notActivated:
            return "exclamationmark.triangle.fill"
        }
    }
    
    var iconColor: Color {
        switch self {
        case .checking:
            return .blue
        case .connected:
            return .green
        case .notPaired, .notReachable, .watchAppNotInstalled, .notActivated:
            return .orange
        }
    }
    
    var canRetryConnection: Bool {
        switch self {
        case .checking, .connected:
            return false
        default:
            return true
        }
    }
}
