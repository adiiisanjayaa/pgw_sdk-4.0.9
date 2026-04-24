/*
 * Created by DavidBilly PK on 10/1/23.
 */
class ZaloPayPaymentResponseCode {

  static const String validationFailed = '0099';
  static const String validationFailedDescription = 'Validation failed due to invalid value for %@, these value are required for the payment.';

  static const String invalidPaymentResultResponseCallback = '0099';
  static const String invalidPaymentResultResponseCallbackDescription = 'The payment result response callback cannot be null. Please set the payment result response callback.';

  static const String thirdPartySDKFailed = '0099';
  static const String thirdPartySDKFailedDescription = 'Third party SDK failed. Error: %s.';

  static const String launchPaymentActivityFailed = '0099';
  static const String launchPaymentActivityFailedDescription = 'Launch payment activity failed. Error: %s.';

  static const String paymentInfoInitializationFailed = '0099';
  static const String paymentInfoInitializationFailedDescription = 'The payment info initialization failed.';

  static const String paymentSuccess = '0000';
  static const String paymentSuccessDescription = 'The payment success, please use payment token for request transaction status inquiry API.';

  static const String paymentCancelled = '0001';
  static const String paymentCancelledDescription = 'The payment cancelled, please check ZaloPayResult for more information.';

  static const String paymentFailed = '0002';
  static const String paymentFailedDescription = 'The payment failed, please check ZaloPayResult for more information.';
}