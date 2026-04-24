/*
 * Created by DavidBilly PK on 7/6/23.
 */

import 'package:pgw_sdk/enum/api_response_code.dart';
import 'package:pgw_sdk/enum/google_pay_api_environment.dart';
import 'package:pgw_sdk/enum/installment_interest_type_code.dart';
import 'package:pgw_sdk/enum/payment_channel_code.dart';
import 'package:pgw_sdk/enum/qr_type_code.dart';
import 'package:pgw_sdk/enum/apple_pay_payment_response_code.dart';
import 'package:pgw_sdk/enum/google_pay_payment_response_code.dart';
import 'package:pgw_sdk/enum/deep_link_payment_response_code.dart';
import 'package:pgw_sdk/enum/zalo_pay_api_environment.dart';
import 'package:pgw_sdk/enum/zalo_pay_payment_response_code.dart';
import 'package:pgw_sdk_example/apis/config.dart';
import 'package:pgw_sdk_example/constants.dart';
import 'package:pgw_sdk_example/helper.dart';
import 'package:pgw_sdk_example/main.dart';
import 'package:pgw_sdk/core/pgw_sdk_delegate.dart';
import 'package:pgw_sdk/core/pgw_sdk_helper_delegate.dart';
import 'package:pgw_sdk_example/scenes/home_screen.dart';

class PaymentApi {

  /// Reference: https://developer.2c2p.com/docs/sdk-classes-payment-info#payment-request
  /// request: https://developer.2c2p.com/docs/sdk-classes-apis-interface#do-payment-request-api
  /// request.payment.code: https://developer.2c2p.com/docs/sdk-classes-payment-info#payment-code
  /// request.payment.data: https://developer.2c2p.com/docs/sdk-classes-payment-info#payment-data
  final paymentRequest = { /// https://developer.2c2p.com/docs/sdk-classes-apis-interface#do-payment-request-api
    'paymentToken': String,
    'clientId': String,
    'locale': String,
    'payment': {
      'code': { /// https://developer.2c2p.com/docs/sdk-classes-payment-info#payment-code
        'channelCode': String,
        'agentCode': String,
        'agentChannelCode': String
      },
      'data': { /// https://developer.2c2p.com/docs/sdk-classes-payment-info#payment-data
        'name': String,
        'email': String,
        'mobileNo': String,
        'customerNote': String,
        'billingAddress1': String,
        'billingAddress2': String,
        'billingAddress3': String,
        'billingCity': String,
        'billingState': String,
        'billingPostalCode': String,
        'billingCountryCode': String,
        'cardNo': String,
        'expiryMonth': int,
        'expiryYear': int,
        'securityCode': String,
        'pin': String,
        'bank': String,
        'country': String,
        'installmentInterestType': String,
        'installmentPeriod': int,
        'installmentPayLaterPeriod': int,
        'accountNo': String,
        'token': String,
        'qrType': String,
        'paymentExpiry': String,
        'tokenize': bool,
        'fxRateId': String,
        'loyaltyPoints': [{
          'providerId': String,
          'accountNo': String,
          'accountAuthData': String,
          'redeemAmount': double,
          'rewards': [{
              'id': String,
              'quantity': int
          }]
        }],
        'issuedMonth': int,
        'issuedYear': int,
      }
    }
  };

  /// Reference: https://developer.2c2p.com/docs/response-code-payment-flow
  /// Response: https://developer.2c2p.com/docs/sdk-classes-apis-interface#do-payment-response-api
  void proceedTransaction(Map<String, dynamic> request, [String? channelCode]) {

    PGWSDK().proceedTransaction(request, (response) {

      if(response['responseCode'] == APIResponseCode.transactionAuthenticateRedirect || response['responseCode'] == APIResponseCode.transactionAuthenticateFullRedirect) {

        String redirectUrl = response['data'];
        handleRedirectUrl(redirectUrl);
      } else if (response['responseCode'] == APIResponseCode.transactionExternalBrowser) {

        handleDeepLinkPayment(response);
      } else if (response['responseCode'] == APIResponseCode.transactionPaymentSlip) {

        String redirectUrl = response['data'];
        handleRedirectUrl(redirectUrl);
      } else if (response['responseCode'] == APIResponseCode.transactionExternalApplication) {

        if(channelCode == PaymentChannelCode.channel.zaloPay) {

          handleZaloPay(response);
        } else {

          handleDeepLinkPayment(response);
        }
      } else if (response['responseCode'] == APIResponseCode.transactionQRPayment) {

        String redirectUrl = response['data'];
        String responseCode = response['responseCode'];
        handleRedirectUrl(redirectUrl, responseCode);
      } else if(response['responseCode'] == APIResponseCode.transactionCompleted) {

        ///Do transaction status inquiry
        infoApi.transactionStatus(Config.paymentToken);
      } else {

        ///Get error response and display error.
        CustomTabBar.showAlertDialog(Constants.apiDoPayment.$1, prettyJson(response, indent: 2));
      }
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-handle-pgw-payment-authentication
  void handleRedirectUrl(String url, [String? responseCode]) {

    CustomTabBar.webViewScreen(url, responseCode);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-references-handle-deeplink-payment-flow-by-pgw-sdk-helper
  void handleDeepLinkPayment(Map<String, dynamic> transactionResultResponse) {

    PGWSDKHelper().proceedDeepLinkPayment(transactionResultResponse, (response) {

      if(response['responseCode'] == DeepLinkPaymentResponseCode.paymentTransactionStatusInquiry) {

        ///Do transaction status inquiry
        infoApi.transactionStatus(response['paymentToken']);
      } else {

        CustomTabBar.showAlertDialog(Constants.paymentDeepLinkPayment.$1, prettyJson(response, indent: 2));
      }
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-credit-debit-card
  void globalCreditDebitCard() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'CC'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '4111111111111111',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'securityCode': '123'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-credit-debit-card-local
  void localCreditDebitCard() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'KBZ'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '9505081000124728',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'pin': '111111'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-customer-tokenization
  void customerTokenization() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'CC'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '4111111111111111',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'securityCode': '123',
          'tokenize': true
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-customer-tokenization-without-authorization
  ///            https://developer.2c2p.com/docs/sdk-e-wallet-tokenization-without-authorization
  void customerTokenizationWithoutAuthorisation() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'CC'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '4111111111111111',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'securityCode': '123'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-payment-with-customer-token
  void customerToken() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'CC'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'token': '20052010380915759367',
          'securityCode': '123'
        }
      }
    };

    proceedTransaction(request);
  }

  /// https://developer.2c2p.com/docs/sdk-installment-payment-plan
  void installmentPaymentPlan() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'IPP'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '4111111111111111',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'securityCode': '123',
          'installmentInterestType': InstallmentInterestTypeCode.merchant,
          'installmentPeriod': 3
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-recurring-payment-plan
  void recurringPaymentPlan() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'CC'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '4111111111111111',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'securityCode': '123'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-third-party-payment
  void thirdPartyPayment() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'UPOP'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-user-address-for-payment
  void userAddressForPayment() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'CC'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '4111111111111111',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'securityCode': '123',
          'billingAddress1': '30 Raffles Pl',
          'billingAddress2': '#32-01',
          'billingAddress3': 'CIMB Plaza',
          'billingCity': 'Singapore',
          'billingState': 'Singapore',
          'billingPostalCode': '048622',
          'billingCountryCode': 'SG',
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-online-direct-debit
  void onlineDirectDebit() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.oneTwoThree,
          'agentCode': 'THKTB',
          'agentChannelCode': PaymentChannelCode.agentChanel.onlineDirectDebit
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-deep-link-payment
  void deepLinkPayment() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.oneTwoThree,
          'agentCode': 'THSCB',
          'agentChannelCode': PaymentChannelCode.agentChanel.deepLinkPayment
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-internet-banking
  void internetBanking() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.oneTwoThree,
          'agentCode': 'THSCB',
          'agentChannelCode': PaymentChannelCode.agentChanel.internetBanking
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-web-payment
  void webPayment() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.oneTwoThree,
          'agentCode': 'THBBL',
          'agentChannelCode': PaymentChannelCode.agentChanel.webPayment
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-pay-at-counter
  void payAtCounter() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.oneTwoThree,
          'agentCode': 'BIGC',
          'agentChannelCode': PaymentChannelCode.agentChanel.overTheCounter
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-self-service-machines
  void selfServiceMachines() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.oneTwoThree,
          'agentCode': 'THSCB',
          'agentChannelCode': PaymentChannelCode.agentChanel.automatedTellerMachine
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-qr-payment
  void qrPayment() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'MCEMVQR'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'qrType': QRTypeCode.url
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-buy-now-pay-later
  void buyNowPayLater() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'GRABBNPL'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-gcash
  ///            https://developer.2c2p.com/docs/sdk-method-grab-pay
  ///            https://developer.2c2p.com/docs/sdk-method-touch-n-go
  ///            https://developer.2c2p.com/docs/sdk-method-true-money-wallet
  ///            https://developer.2c2p.com/docs/sdk-method-wave-pay
  ///            https://developer.2c2p.com/docs/sdk-method-ok-dollar-wallet
  ///            https://developer.2c2p.com/docs/sdk-method-boost-wallet
  ///            https://developer.2c2p.com/docs/sdk-method-master-pass
  ///            https://developer.2c2p.com/docs/sdk-method-paypal-wallet
  ///            https://developer.2c2p.com/docs/sdk-method-m-pitesan
  ///            https://developer.2c2p.com/docs/sdk-method-spa-wallet
  ///            https://developer.2c2p.com/docs/sdk-method-kbzpay
  ///            https://developer.2c2p.com/docs/sdk-method-cb-pay
  ///            https://developer.2c2p.com/docs/sdk-method-ovo
  ///            https://developer.2c2p.com/docs/sdk-method-linkaja
  ///            https://developer.2c2p.com/docs/sdk-method-alipay
  ///            https://developer.2c2p.com/docs/sdk-references-handle-deeplink-payment-flow-by-pgw-sdk-helper
  void digitalPayment() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'GRAB'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-references-handle-deeplink-payment-flow-by-pgw-sdk-helper
  void linePay() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.linePay
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-apple-pay
  ///            https://developer.2c2p.com/docs/sdk-references-apple-pay-prerequisite
  /// Request: https://developer.2c2p.com/docs/sdk-helper-payment-request
  /// Response: https://developer.2c2p.com/docs/sdk-helper-apis-interface#apple-pay-payment-result-response
  void applePay() async {

    /// Retrieve payment option detail (Mandatory)
    Map<String, dynamic> paymentOptionDetailRequest = {
      'paymentToken': Config.paymentToken,
      'categoryCode': PaymentChannelCode.category.digitalPayment,
      'groupCode': PaymentChannelCode.group.cardWalletPayment
    };

    Map<String, dynamic> paymentOptionDetailResponse = {};
    await PGWSDK().paymentOptionDetail(paymentOptionDetailRequest, (response) {

      paymentOptionDetailResponse = response;
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });

    Map<String, dynamic>? paymentProvider = paymentOptionDetailResponse['channels'].firstWhere((f) => f['context']?['code']?['channelCode'] == PaymentChannelCode.channel.applePay, orElse: () => null)?['context']?['info']?['paymentProvider'];

    if(paymentProvider != null) {

      /// Retrieve FX (optional)
      Map<String, dynamic> fxRequest = {
        'paymentToken': Config.paymentToken
      };

      Map<String, dynamic> fxResponse = {};
      await PGWSDK().exchangeRate(fxRequest, (response) {

        fxResponse = response;
      }, (error) {

        ///Handle exception error
        ///Get error response and display error
      });

      List fxRates = fxResponse['fxRates'];
      Map<String, dynamic>? fxRate = fxRates.isNotEmpty ? fxRates.first : null;

      /// Verify Apple Pay are support on device (Optional)
      Map<String, dynamic> supportApplePayPaymentResponse = {};
      await PGWSDKHelper().supportApplePayPayment(paymentProvider, (response) {

        supportApplePayPaymentResponse = response;
      }, (error) {

        ///Handle exception error
        ///Get error response and display error
        CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
      });

      if(supportApplePayPaymentResponse['responseCode'] == ApplePayPaymentResponseCode.supportedDevice) {

        PGWSDKHelper().proceedApplePayPayment(paymentProvider, fxRate, (response) { ///null or fx

          if(response['responseCode'] == ApplePayPaymentResponseCode.tokenGeneratedSuccess) {

            Map<String, dynamic> request = {
              'paymentToken': Config.paymentToken,
              'payment': {
                'code': {
                  'channelCode': PaymentChannelCode.channel.applePay
                },
                'data': {
                  'name': 'DavidBilly',
                  'email': 'davidbilly@2c2p.com',
                  'mobileNo': '0888888888',
                  'token': response['token'],
                  'fxRateId': fxRate?['id'] ?? ''
                }
              }
            };

            proceedTransaction(request);
          } else {

            CustomTabBar.showAlertDialog(Constants.paymentApplePay.$1, prettyJson(response, indent: 2));
          }
        }, (error) {

          ///Handle exception error
          ///Get error response and display error
          CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
        });
      } else {

        CustomTabBar.showAlertDialog(Constants.paymentApplePay.$1, prettyJson(supportApplePayPaymentResponse, indent: 2));
      }
    } else {

      CustomTabBar.showAlertDialog(Constants.paymentApplePay.$1, Constants.errorApplePayNotEnabled);
    }
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-google-pay
  ///            https://developer.2c2p.com/docs/sdk-references-google-pay-prerequisite
  void googlePay() async {

    /// Retrieve payment option detail (Mandatory)
    Map<String, dynamic> paymentOptionDetailRequest = {
      'paymentToken': Config.paymentToken,
      'categoryCode': PaymentChannelCode.category.digitalPayment,
      'groupCode': PaymentChannelCode.group.cardWalletPayment
    };

    Map<String, dynamic> paymentOptionDetailResponse = {};
    await PGWSDK().paymentOptionDetail(paymentOptionDetailRequest, (response) {

      paymentOptionDetailResponse = response;
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });

    Map<String, dynamic>? paymentProvider = paymentOptionDetailResponse['channels'].firstWhere((f) => f['context']?['code']?['channelCode'] == PaymentChannelCode.channel.googlePay, orElse: () => null)?['context']?['info']?['paymentProvider'];

    if(paymentProvider != null) {

      /// Retrieve FX (optional)
      Map<String, dynamic> fxRequest = {
        'paymentToken': Config.paymentToken
      };

      Map<String, dynamic> fxResponse = {};
      await PGWSDK().exchangeRate(fxRequest, (response) {

        fxResponse = response;
      }, (error) {

        ///Handle exception error
        ///Get error response and display error
      });

      List fxRates = fxResponse['fxRates'];
      Map<String, dynamic>? fxRate = fxRates.isNotEmpty ? fxRates.first : null;

      /// Verify Google Pay are support on device (Optional)
      Map<String, dynamic> supportGooglePayPaymentResponse = {};
      await PGWSDKHelper().supportGooglePayPayment(paymentProvider, GooglePayAPIEnvironment.test, (response) {

        supportGooglePayPaymentResponse = response;
      }, (error) {

        ///Handle exception error
        ///Get error response and display error
        CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
      });

      if(supportGooglePayPaymentResponse['responseCode'] == GooglePayPaymentResponseCode.supportedDevice) {

        PGWSDKHelper().proceedGooglePayPayment(paymentProvider, fxRate, GooglePayAPIEnvironment.test, (response) { ///null or fx

          if(response['responseCode'] == GooglePayPaymentResponseCode.tokenGeneratedSuccess) {

            Map<String, dynamic> request = {
              'paymentToken': Config.paymentToken,
              'payment': {
                'code': {
                  'channelCode': PaymentChannelCode.channel.googlePay
                },
                'data': {
                  'name': 'DavidBilly',
                  'email': 'davidbilly@2c2p.com',
                  'mobileNo': '0888888888',
                  'token': response['token'],
                  'fxRateId': fxRate?['id'] ?? ''
                }
              }
            };

            proceedTransaction(request);
          } else {

            CustomTabBar.showAlertDialog(Constants.paymentGooglePay.$1, prettyJson(response, indent: 2));
          }
        }, (error) {

          ///Handle exception error
          ///Get error response and display error
          CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
        });
      } else {

        CustomTabBar.showAlertDialog(Constants.paymentGooglePay.$1, prettyJson(supportGooglePayPaymentResponse, indent: 2));
      }
    } else {

      CustomTabBar.showAlertDialog(Constants.paymentGooglePay.$1, Constants.errorGooglePayNotEnabled);
    }
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-card-loyalty-point-payment
  void cardLoyaltyPointPayment() {

    List loyaltyPoints = [];
    List rewards = [];

    /// Loyalty point reward info can be retrieve from Loyalty Point Info API
    Map<String, dynamic> reward = {
      'id': '1792e2b5-8b41-4712-9b44-4c857ce90c3e',
      'quantity': 1.00
    };
    rewards.add(reward);

    /// Loyalty point info can be retrieve from Loyalty Point Info API
    Map<String, dynamic> loyaltyPoint = {
      'providerId': 'DGC',
      'accountNo': '',
      'accountAuthData': '',
      'redeemAmount': 1.00,
      'rewards': rewards
    };
    loyaltyPoints.add(loyaltyPoint);

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': 'CC'
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '4111111111111111',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'securityCode': '123',
          'loyaltyPoints': loyaltyPoints
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-zalopay
  ///            https://developer.2c2p.com/docs/sdk-references-zalopay-prerequisite
  /// Request: https://developer.2c2p.com/docs/sdk-helper-payment-request
  /// Response: https://developer.2c2p.com/docs/sdk-helper-apis-interface#zalopay-payment-result-response
  void zaloPay() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.zaloPay
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request, PaymentChannelCode.channel.zaloPay);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-zalopay#6-construct-zalopay-payment-request
  void handleZaloPay(Map<String, dynamic> transactionResultResponse) {

    PGWSDKHelper().proceedZaloPayPayment(transactionResultResponse, ZaloPayAPIEnvironment.sandbox, (response) {

      if(response['responseCode'] == ZaloPayPaymentResponseCode.paymentSuccess) {

        ///Do transaction status inquiry
        infoApi.transactionStatus(response['paymentToken']);
      } else {

        CustomTabBar.showAlertDialog(Constants.paymentZaloPay.$1, prettyJson(response, indent: 2));
      }
    }, (error) {

      ///Handle exception error
      ///Get error response and display error
      CustomTabBar.showAlertDialog(Constants.titlePGWSDKError, 'Error: $error');
    });
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-triplea
  void cryptocurrency() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.tripleAWallet
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888'
        }
      }
    };

    proceedTransaction(request);
  }

  /// Reference: https://developer.2c2p.com/docs/sdk-method-web-payment-card
  void webPaymentCard() {

    Map<String, dynamic> request = {
      'paymentToken': Config.paymentToken,
      'payment': {
        'code': {
          'channelCode': PaymentChannelCode.channel.oneTwoThree,
          'agentCode': 'VNABB',
          'agentChannelCode': PaymentChannelCode.agentChanel.webPayment
        },
        'data': {
          'name': 'DavidBilly',
          'email': 'davidbilly@2c2p.com',
          'mobileNo': '0888888888',
          'cardNo': '9704160000000018',
          'expiryMonth': 12,
          'expiryYear': 2025,
          'issuedMonth': 1,
          'issuedYear': 2023,
          'securityCode': '123'
        }
      }
    };

    proceedTransaction(request);
  }
}