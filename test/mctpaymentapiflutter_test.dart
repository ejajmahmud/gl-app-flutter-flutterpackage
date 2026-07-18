import 'package:flutter_test/flutter_test.dart';
import 'package:mctpaymentapiflutter/mctpaymentapiflutter.dart';
import 'package:mctpaymentapiflutter/mctpaymentapiflutter_platform_interface.dart';
import 'package:mctpaymentapiflutter/mctpaymentapiflutter_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockMctpaymentapiflutterPlatform
    with MockPlatformInterfaceMixin
    implements MctpaymentapiflutterPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final MctpaymentapiflutterPlatform initialPlatform =
      MctpaymentapiflutterPlatform.instance;

  test('$MethodChannelMctpaymentapiflutter is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelMctpaymentapiflutter>());
  });

  test('getPlatformVersion', () async {
    Mctpaymentapiflutter mctpaymentapiflutterPlugin =
        Mctpaymentapiflutter("", "");
    MockMctpaymentapiflutterPlatform fakePlatform =
        MockMctpaymentapiflutterPlatform();
    MctpaymentapiflutterPlatform.instance = fakePlatform;

    expect(await mctpaymentapiflutterPlugin.getPlatformVersion(), '42');
  });
}
