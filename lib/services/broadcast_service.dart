import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class BroadcastService {
  static const MethodChannel _channel = MethodChannel('com.example.assignment2/broadcast');

  static Function(String)? onCustomBroadcastReceived;
  static Function(int)? onBatteryChanged;

  /// Initializes the method channel call handler to receive callbacks from Kotlin
  static void initialize() {
    _channel.setMethodCallHandler((MethodCall call) async {
      switch (call.method) {
        case 'onCustomBroadcastReceived':
          final String message = call.arguments['message'] ?? '';
          if (onCustomBroadcastReceived != null) {
            onCustomBroadcastReceived!(message);
          }
          break;
        case 'onBatteryChanged':
          final int percentage = call.arguments['percentage'] ?? -1;
          if (onBatteryChanged != null) {
            onBatteryChanged!(percentage);
          }
          break;
        default:
          throw MissingPluginException();
      }
    });
  }

  /// Sends a custom broadcast intent with the given message
  static Future<void> sendCustomBroadcast(String message) async {
    try {
      await _channel.invokeMethod('sendCustomBroadcast', {'message': message});
    } on PlatformException catch (e) {
      debugPrint("Failed to send custom broadcast: ${e.message}");
    }
  }

  /// Registers the battery receiver to start listening to system battery updates
  static Future<void> registerBatteryReceiver() async {
    try {
      await _channel.invokeMethod('registerBatteryReceiver');
    } on PlatformException catch (e) {
      debugPrint("Failed to register battery receiver: ${e.message}");
    }
  }

  /// Unregisters the battery receiver to stop listening and save resources
  static Future<void> unregisterBatteryReceiver() async {
    try {
      await _channel.invokeMethod('unregisterBatteryReceiver');
    } on PlatformException catch (e) {
      debugPrint("Failed to unregister battery receiver: ${e.message}");
    }
  }
}
