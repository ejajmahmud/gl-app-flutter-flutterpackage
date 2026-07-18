import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'mctpaymentapiflutter_platform_interface.dart';

/// An implementation of [MctpaymentapiflutterPlatform] that uses method channels.
class MethodChannelMctpaymentapiflutter extends MctpaymentapiflutterPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('mctpaymentapiflutter');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
