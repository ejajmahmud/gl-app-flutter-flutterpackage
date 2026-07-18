import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'mctpaymentapiflutter_method_channel.dart';

abstract class MctpaymentapiflutterPlatform extends PlatformInterface {
  /// Constructs a MctpaymentapiflutterPlatform.
  MctpaymentapiflutterPlatform() : super(token: _token);

  static final Object _token = Object();

  static MctpaymentapiflutterPlatform _instance = MethodChannelMctpaymentapiflutter();

  /// The default instance of [MctpaymentapiflutterPlatform] to use.
  ///
  /// Defaults to [MethodChannelMctpaymentapiflutter].
  static MctpaymentapiflutterPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [MctpaymentapiflutterPlatform] when
  /// they register themselves.
  static set instance(MctpaymentapiflutterPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
