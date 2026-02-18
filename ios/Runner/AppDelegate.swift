import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
    /// Reference to the WatchOSMethodChannelHandler to manage WatchOS Method Channel communication.
    private var watchOSMethodChannelHandler: WatchOSMethodChannelHandler?
    
    
    override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    
    func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
        GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

        // Create the MethodChannel for WatchOS communication
        let watchChannel = FlutterMethodChannel(name: "watchOS_communication", binaryMessenger: engineBridge.applicationRegistrar.messenger())

        // Initialize the WatchOSMethodChannelHandler with the created channel
        watchOSMethodChannelHandler = WatchOSMethodChannelHandler(channel: watchChannel)

    }
}
