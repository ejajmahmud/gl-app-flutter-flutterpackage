import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mctpaymentapiflutter/mctpaymentapiflutter_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelMctpaymentapiflutter platform = MethodChannelMctpaymentapiflutter();
  const MethodChannel channel = MethodChannel('mctpaymentapiflutter');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '42';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });
}
