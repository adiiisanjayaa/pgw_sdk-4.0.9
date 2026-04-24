/*
* Created by DavidBilly PK on 10/5/24.
*/

import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:pgw_sdk/core/pgw_sdk_pigeon.dart';

class PGWSDK {

  static PGWSDK? _instance;
  final _api = PGWApi();

  PGWSDK._();

  factory PGWSDK() => _instance ??= PGWSDK._();

  Future<void> initialize(Map<String, dynamic> request, Function(dynamic) error) async {

    try {

      WidgetsFlutterBinding.ensureInitialized();

      await _api.initialize(json.encode(request));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> clientId(Function(String) response, Function(dynamic) error) async {

    try {

      response.call(await _api.clientId());
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> configuration(Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.configuration()));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> paymentOption(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.paymentOption(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> paymentOptionDetail(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.paymentOptionDetail(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> proceedTransaction(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.proceedTransaction(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> customerTokenInfo(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.customerTokenInfo(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> exchangeRate(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.exchangeRate(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> userPreference(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.userPreference(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> transactionStatus(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.transactionStatus(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> systemInitialization(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.systemInitialization(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> paymentNotification(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.paymentNotification(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> cancelTransaction(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.cancelTransaction(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }

  Future<void> loyaltyPointInfo(Map<String, dynamic> request, Function(Map<String, dynamic>) response, Function(dynamic) error) async {

    try {

      response.call(json.decode(await _api.loyaltyPointInfo(json.encode(request))));
    } catch (e) {

      error.call(e);
    }
  }
}