import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mctpaymentapiflutter/model/error_reponse.dart';
import 'package:mctpaymentapiflutter/model/payment_account_info.dart';
import 'package:mctpaymentapiflutter/model/payment_request.dart';

import 'mctpaymentapiflutter_platform_interface.dart';
import 'model/payment_status.dart';

class Mctpaymentapiflutter {
  static const MethodChannel _channel = MethodChannel('mctpaymentapiflutter');
  Mctpaymentapiflutter(String appId, String secretKey) {
    _initialize(appId, secretKey);
  }
  // Async method to handle initialization
  Future<void> _initialize(String appId, String secretKey) async {
    await Future.delayed(Duration(seconds: 2), () async {
      try {
        var data = AccountInfo(appId: appId, secretKey: secretKey);
        data.buildMode = kDebugMode;
        await _channel.invokeMethod('onMCTPayment', data.toJson());
      } catch (e) {
        print("Error calling method: $e");
      }
    });
  }

  Future<String?> getPlatformVersion() {
    return MctpaymentapiflutterPlatform.instance.getPlatformVersion();
  }

  Future<Either<ErrorResponse, PaymentStatus>> processPayment(
      PaymentRequest paymentRequest) async {
    try {
      var result = await _channel.invokeMethod(
          'processPayment', paymentRequest.toJson());
      var dataMap = Map<String, dynamic>.from(result);
      if (dataMap.containsKey('is_error')) {
        ErrorResponse errorResponse = ErrorResponse.fromMap(dataMap);
        return Left(errorResponse);
      }
      PaymentStatus paymentStatus = PaymentStatus.fromMap(dataMap);
      return Right(paymentStatus);
    } on PlatformException catch (e) {
      ErrorResponse errorResponse = ErrorResponse(
          message: e.message ?? "Failed to get objects from native",
          data: [],
          provider: "");
      return Left(errorResponse);
    }
  }
}
