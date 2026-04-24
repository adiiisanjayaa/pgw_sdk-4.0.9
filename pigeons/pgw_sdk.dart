import 'package:pigeon/pigeon.dart';

@HostApi()
abstract class PGWApi {

  @async String initialize(String request);

  String clientId();

  String configuration();

  @async String paymentOption(String request);

  @async String paymentOptionDetail(String request);

  @async String proceedTransaction(String request);

  @async String customerTokenInfo(String request);

  @async String exchangeRate(String request);

  @async String userPreference(String request);

  @async String transactionStatus(String request);

  @async String systemInitialization(String request);

  @async String paymentNotification(String request);

  @async String cancelTransaction(String request);

  @async String loyaltyPointInfo(String request);
}

@HostApi()
abstract class PGWHelperApi {

  @async String supportApplePayPayment(String request);

  @async String proceedApplePayPayment(String request, String? fx);

  @async String supportGooglePayPayment(String request, int? googlePayAPIEnvironment);

  @async String proceedGooglePayPayment(String request, String? fx, int? googlePayAPIEnvironment);

  @async String proceedDeepLinkPayment(String request);

  @async String proceedZaloPayPayment(String request, String? zaloPayAPIEnvironment);
}