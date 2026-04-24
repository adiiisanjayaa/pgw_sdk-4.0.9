/*
 * Created by DavidBilly PK on 26/5/23.
 */
class GooglePayPaymentResponseCode {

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

  static const String tokenGeneratedSuccess = '0000';
  static const String tokenGeneratedSuccessDescription = 'The Google Pay token successfully generated.';

  static const String supportedDevice = '0000';
  static const String supportedDeviceDescription = 'The Google Pay supported on this device.';

  static const String tokenGenerateFailed = '0001';
  static const String tokenGenerateFailedDescription = 'The Google Pay token generate failed.';

  static const String paymentCancelled = '0002';
  static const String paymentCancelledDescription = 'The Google Pay cancelled.';

  static const String unsupportedDevice = '0003';
  static const String unsupportedDeviceDescription = 'The Google Pay unsupported on this device.';

  static const String paymentFailed = '0004';
  static const String paymentFailedDescription = 'The Google Pay payment failed, please check GooglePayResult for more information.';

  static const String payloadReadyToRequestFailed = '0005';
  static const String payloadReadyToRequestFailedDescription = 'The Google Pay ready to request payload generate failed.';

  static const String payloadPaymentDataRequestFailed = '0005';
  static const String payloadPaymentDataRequestFailedDescription = 'The Google Pay payment data request payload generate failed.';
}