/*
 * Created by DavidBilly PK on 26/5/23.
 */
class ApplePayPaymentResponseCode {

  static const String validationFailed = '0099';
  static const String validationFailedDescription = 'Validation failed due to invalid value for %@, these value are required for the payment.';

  static const String invalidPaymentResultResponseCallback = '0099';
  static const String invalidPaymentResultResponseCallbackDescription = 'The payment result response callback cannot be null. Please set the payment result response callback.';

  static const String tokenGeneratedSuccess = '0000';
  static const String tokenGeneratedSuccessDescription = 'The Apple Pay token successfully generated.';

  static const String supportedDevice = '0000';
  static const String supportedDeviceDescription = 'The Apple Pay supported on this device.';

  static const String tokenGenerateFailed = '0001';
  static const String tokenGenerateFailedDescription = 'The Apple Pay token generate failed.';

  static const String paymentCancelled = '0002';
  static const String paymentCancelledDescription = 'The Apple Pay cancelled.';

  static const String unsupportedDevice = '0003';
  static const String unsupportedDeviceDescription = 'The Apple Pay unsupported on this device.';
}