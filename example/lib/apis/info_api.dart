/*
 * Created by DavidBilly PK on 7/6/23.
 */

import 'package:flutter/cupertino.dart';
import 'package:pgw_sdk/enum/api_response_code.dart';
import 'package:pgw_sdk/enum/payment_channel_code.dart';
import 'package:pgw_sdk/enum/payment_notification_platform_code.dart';
import 'package:pgw_sdk_example/apis/config.dart';
import 'package:pgw_sdk_example/constants.dart';
import 'package:pgw_sdk/core/pgw_sdk_delegate.dart';
import 'package:pgw_sdk_example/helper.dart';
import 'package:pgw_sdk_example/scenes/home_screen.dart';

class InfoApi {

  /// Request: https://developer.2c2p.com/docs/sdk-classes-payment-request#init-pgw-sdk
  Future<void> initialize() async {

    Map<String, dynamic> request = {
      'apiEnvironment': Config.apiEnvironment,
      'log': true
    };

    await PGWSDK().initialize(request, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  void clientId() {

    PGWSDK().clientId((response) {

      CustomTabBar.showAlertDialog(Constants.apiClientId.$1, response);
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  void configuration() {

    PGWSDK().configuration((response) {

      CustomTabBar.showAlertDialog(Constants.apiConfiguration.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-payment-option
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#payment-option-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#payment-option-response-api
  void paymentOption() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken
    };

    PGWSDK().paymentOption(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

        response['channels'].forEach((channel) {

          String channelName = channel['name'];
          debugPrint('channel: $channelName');
        });

        Map<String, dynamic> merchantInfo = response['merchantInfo'];
        String merchantName = merchantInfo['name'];
        String merchantId = merchantInfo['id'];

        debugPrint('merchant info >> name: $merchantName, id: $merchantId');
      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiPaymentOption.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-payment-option-details
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#payment-option-detail-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#payment-option-detail-response-api
  void paymentOptionDetail() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'categoryCode': PaymentChannelCode.category.globalCardPayment,
      'groupCode': PaymentChannelCode.group.creditCard
    };

    PGWSDK().paymentOptionDetail(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

        response['channels'].forEach((channel) {

          String channelName = channel['name'];
          debugPrint('channel: $channelName');

          String validationName = channel['context']['validation']['name'];
          debugPrint('context.validation.name: $validationName');
        });

        List prefixes = response['validation']?['cardNo']?['prefixes'] ?? [];
        for (String prefix in prefixes) {

          debugPrint('validation.cardNo.prefix: $prefix');
        }
      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiPaymentOptionDetail.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-customer-tokens-information
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#customer-token-info-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#customer-token-info-response-api
  void customerTokenInfo() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken
    };

    PGWSDK().customerTokenInfo(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

        List customerTokens = response['customerTokens'];
        debugPrint('customerTokens length: ${customerTokens.length}');
      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiCustomerTokenInfo.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-exchange-rate
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#exchange-rate-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#exchange-rate-response-api
  void exchangeRate() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken
    };

    PGWSDK().exchangeRate(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

        List customerTokens = response['fxRates'];
        debugPrint('fx rate length: ${customerTokens.length}');
      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiExchangeRate.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-user-preference
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#user-preference-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#user-preference-response-api
  void userPreference() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken
    };

    PGWSDK().userPreference(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

        Map<String, dynamic> info = response['info'];
        List channels = info['channels'];

        debugPrint('channels length: ${channels.length}');
      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiUserPreference.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/api-sdk-transaction-status-inquiry
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#transaction-status-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#transaction-status-response-api
  void transactionStatus([String? paymentToken]) {

    Map<String, dynamic> request = {
      'paymentToken': paymentToken ?? Config.paymentToken,
      'additionalInfo': true
    };

    PGWSDK().transactionStatus(request, (response) {

      if (response['responseCode'] == APIResponseCode.transactionCompleted) {

        Map<String, dynamic> additionalInfo = response['additionalInfo'];

        debugPrint('invoiceNo: ${additionalInfo['transactionInfo']['invoiceNo']}');
      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiTransactionStatus.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-pgw-initialization
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#system-initialization-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#system-initialization-response-api
  void systemInitialization() {

    Map<String, dynamic> request = <String, dynamic>{};

    PGWSDK().systemInitialization(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiSystemInitialization.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-payment-notification
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#payment-notification-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#payment-notification-response-api
  void paymentNotification() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'platform': PaymentNotificationPlatformCode.facebook,
      'recipientId': '001',
      'recipientName': 'DavidBilly'
    };

    PGWSDK().paymentNotification(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiPaymentNotification.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-cancel-transaction
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#cancel-transaction-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#cancel-transaction-response-api
  void cancelTransaction() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken
    };

    PGWSDK().cancelTransaction(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiCancelTransaction.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-api-loyalty-point-information
  /// Request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#loyalty-point-info-request-api
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#loyalty-point-info-response-api
  void loyaltyPointInfo() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'providerId': 'DGC'
    };

    PGWSDK().loyaltyPointInfo(request, (response) {

      if (response['responseCode'] == APIResponseCode.apiSuccess) {

      } else {

        ///Get error response and display error
      }

      CustomTabBar.showAlertDialog(Constants.apiLoyaltyPointInfo.$1, prettyJson(response, indent: 2));
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }
}