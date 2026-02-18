import 'dart:async';
import 'dart:developer';

import 'package:flutter/services.dart';

class WatchOSCommunicationService {
  WatchOSCommunicationService._() {
    initialize();
  }

  static final WatchOSCommunicationService instance =
      WatchOSCommunicationService._();

  /// The [MethodChannel] used to communicate with the native iOS code.
  static const MethodChannel _channel = MethodChannel('watchOS_communication');

  /// A [StreamController] for reachability changes of the WatchOS app.
  final StreamController<bool> _reachabilityController =
      StreamController<bool>.broadcast();

  /// Stream of reachability changes of the WatchOS app.
  Stream<bool> get watchReachabilityStream => _reachabilityController.stream;

  /// Initializes the Method Call Handler to listen for incoming messages from iOS.
  void initialize() {
    print('Initializing WatchOSCommunicationService...');
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  Future<void> sendMessageToWatch(Map<String, dynamic> message) async {
    try {
      final asd = await _channel.invokeMethod('sendMessage', message);
      print('Sending message to watch: $asd');
    } on PlatformException catch (e, st) {
      log('Sending message to watch failed with error', error: e);
      print('Error details: ${e}');
      print('Stack trace: $st');
    }
  }

  Future<void> isWatchReachable() async {
    try {
      final isReachable = await _channel.invokeMethod('isWatchReachable');
      print('Watch is reachable: $isReachable');
    } on PlatformException catch (e) {
      log('Check watch reachability failed with error', error: e);
      _reachabilityController.addError(e);
    }
  }

  Future<void> getWatchInfo() async {
    try {
      final watchInfo = await _channel.invokeMethod('getWatchInfo');
      print('Watch info: $watchInfo');
    } on PlatformException catch (e) {
      log('Get watch info failed with error', error: e);
      _reachabilityController.addError(e);
    }
  }

  Future<Map<String, dynamic>?> _handleMethodCall(MethodCall call) async {
    print('Received method call: ${call.method} ${call.arguments}');

    try {
      if (call.method == 'getMatch') {
        return {
          'homeTeam': {
            'id': '1',
            'name': 'team1 - Juri',
            'players': [
              {'id': '1', 'name': 'Juri'}
            ]
          },
          'awayTeam': {
            'id': '2',
            'name': 'team2 - Joni',
            'players': [
              {'id': '2', 'name': 'Joni'}
            ]
          },
          'homeScore': 4,
          'awayScore': 2,
          'status': 'none',
        };
      } else if (call.method == 'updateMatch') {
        print('UPDATE MATCH');
      }
      // Make sure that the arguments are not null and are of the correct type.
      if (call.arguments == null || call.arguments is! Map) {
        print('Received method call with null arguments');

        // Return an error response to iOS.
        return {
          'error': 'Invalid arguments received',
        };
      }

      print(
          'Received method call ${call.method} with arguments: ${call.arguments}');
      return null;
    } catch (e) {
      print('Error handling method call: $e');

      // Return an error response to iOS.
      return {
        'error': 'Error handling method call: $e',
      };
    }
  }
}
