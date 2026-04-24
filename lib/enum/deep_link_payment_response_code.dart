/*
 * Created by DavidBilly PK on 26/5/23.
 */
class DeepLinkPaymentResponseCode {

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

  static const String paymentTransactionStatusInquiry = '0000';
  static const String paymentTransactionStatusInquiryDescription = 'Deep link callback from app, please use payment token for request transaction status inquiry API.';

  static const String paymentTokenNotFound = '0001';
  static const String paymentTokenNotFoundDescription = 'Deep link callback from app, but payment token not found.';

  static const String paymentCancelled = '0002';
  static const String paymentCancelledDescription = 'The payment cancelled.';

  static const String openAppWithDataSuccess = '0003';
  static const String openAppWithDataSuccessDescription = 'Open app by data success.';

  static const String openAppWithFallbackDataSuccess = '0003';
  static const String openAppWithFallbackDataSuccessDescription = 'Open app by fallback data success.';

  static const String retryOpenAppWithFallbackData = '0004';
  static const String retryOpenAppWithFallbackDataDescription = 'Open app by data failed, due to current app is not allowed to query for scheme (info.plist) or user may not install the %@ app. Now re-try open app by fallback data.';

  static const String openAppWithDataAndFallbackFailed = '0005';
  static const String openAppWithDataAndFallbackFailedDescription = 'Open app by data and fallback data both failed.';
}