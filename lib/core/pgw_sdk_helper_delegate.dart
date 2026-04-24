/*
* Created by DavidBilly PK on 10/5/24.
*/

import 'dart:convert';
import 'package:pgw_sdk/core/pgw_sdk_pigeon.dart';

class PGWSDKHelper {

  static PGWSDKHelper? _instance;
  final _apiHelper = PGWHelperApi();

  PGWSDKHelper._();

  factory PGWSDKHelper() => _instance ??= PGWSDKHelper._();

  Future<void> supportApplePayPayment(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _apiHelper.supportApplePayPayment(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> proceedApplePayPayment(Map<String, dynamic> request, Map<String, dynamic>? fx, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _apiHelper.proceedApplePayPayment(json.encode(request), fx != null ? json.encode(fx) : null)));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> supportGooglePayPayment(Map<String, dynamic> request, int googlePayAPIEnvironment, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _apiHelper.supportGooglePayPayment(json.encode(request), googlePayAPIEnvironment)));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> proceedGooglePayPayment(Map<String, dynamic> request, Map<String, dynamic>? fx, int googlePayAPIEnvironment, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(
        await _apiHelper.proceedGooglePayPayment(
          json.encode(request),
          fx != null ? json.encode(fx) : null,
          googlePayAPIEnvironment
        )
      ));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> proceedDeepLinkPayment(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _apiHelper.proceedDeepLinkPayment(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> proceedZaloPayPayment(Map<String, dynamic> request, String zaloPayAPIEnvironment, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _apiHelper.proceedZaloPayPayment(json.encode(request), zaloPayAPIEnvironment)));
    } catch (e) {

      error.call(e);
    }
  }
}