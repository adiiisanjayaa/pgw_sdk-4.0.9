package com.ccpp.pgw.sdk.flutter.core

import android.app.Activity
import com.ccpp.pgw.sdk.android.helper.JSONHelper
import com.ccpp.pgw.sdk.android.model.FXRate
import com.ccpp.pgw.sdk.android.model.PaymentProvider
import com.ccpp.pgw.sdk.android.model.api.TransactionResultResponse
import com.ccpp.pgw.sdk.flutter.helper.SDKHelper
import com.ccpp.pgw.sdk.helper.android.builder.PaymentProviderBuilder
import com.ccpp.pgw.sdk.helper.android.callback.PaymentResultResponseCallback
import com.ccpp.pgw.sdk.helper.android.core.PGWSDKHelper
import com.ccpp.pgw.sdk.helper.android.payment.deeplink.DeepLinkPaymentResponseCode
import com.ccpp.pgw.sdk.helper.android.payment.deeplink.DeepLinkPaymentResultResponse
import com.google.android.gms.wallet.WalletConstants
import io.flutter.Log
import vn.zalopay.sdk.Environment

class PGWSDKHelperFlutter(private val activity: Activity) : PGWHelperApi {

    private val TAG: String = PGWSDKHelperFlutter::class.java.name

    private fun <T> response(callback: (Result<String>) -> Unit) = object : PaymentResultResponseCallback<T> {

        override fun onResponse(response: T) {

            callback.invoke(Result.success(SDKHelper.toJson(response)))
        }

        override fun onFailure(error: Throwable) {

            callback.invoke(Result.failure(FlutterError(Constants.SDK_COMMON_ERROR_CODE, error.message ?: "", "")))
        }
    }

    override fun supportApplePayPayment(request: String, callback: (Result<String>) -> Unit) {

        callback(Result.failure(FlutterError(Constants.SDK_COMMON_ERROR_CODE, Constants.APPLE_PAY_UNSUPPORTED, "")))
    }

    override fun proceedApplePayPayment(request: String, fx: String?, callback: (Result<String>) -> Unit) {

        callback(Result.failure(FlutterError(Constants.SDK_COMMON_ERROR_CODE, Constants.APPLE_PAY_UNSUPPORTED, "")))
    }

    override fun supportGooglePayPayment(request: String, googlePayAPIEnvironment: Long?, callback: (Result<String>) -> Unit) {

        PGWSDKHelper.getInstance().supportGooglePayPayment(
            googlePayAPIEnvironment?.toInt() ?: WalletConstants.ENVIRONMENT_PRODUCTION,
            PaymentProviderBuilder(this.activity).apply {
                paymentProvider(JSONHelper.fromJson(request, PaymentProvider::class.java))
            }.build(),
            this.response(callback)
        )
    }

    override fun proceedGooglePayPayment(request: String, fx: String?, googlePayAPIEnvironment: Long?, callback: (Result<String>) -> Unit) {

        PGWSDKHelper.getInstance().proceedGooglePayPayment(
            googlePayAPIEnvironment?.toInt() ?: WalletConstants.ENVIRONMENT_PRODUCTION,
            PaymentProviderBuilder(this.activity).apply {
                paymentProvider(JSONHelper.fromJson(request, PaymentProvider::class.java))
                fx?.let { fxRate(JSONHelper.fromJson(fx, FXRate::class.java)) }
            }.build(),
            this.response(callback)
        )
    }

    override fun proceedDeepLinkPayment(request: String, callback: (Result<String>) -> Unit) {

        PGWSDKHelper.getInstance().proceedDeepLinkPayment(
            PaymentProviderBuilder(this.activity).apply {
                transactionResultResponse(JSONHelper.fromJson(request, TransactionResultResponse::class.java))
            }.build(),
            object : PaymentResultResponseCallback<DeepLinkPaymentResultResponse> {

                override fun onResponse(response: DeepLinkPaymentResultResponse) {

                    when(response.responseCode) {

                        DeepLinkPaymentResponseCode.OpenAppWithDataSuccess,
                        DeepLinkPaymentResponseCode.OpenAppWithFallbackDataSuccess,
                        DeepLinkPaymentResponseCode.RetryOpenAppWithFallbackData -> {

                            Log.i(TAG, response.responseCode + " :: " + response.responseDescription)
                        }
                        else -> {

                            try {

                                callback(Result.success(SDKHelper.toJson(response)))
                            } catch (e: Exception) {

                                e.printStackTrace()

                                Log.i(TAG, response.responseCode + " :: " + response.responseDescription)
                            }
                        }
                    }
                }

                override fun onFailure(error: Throwable) {

                    callback(Result.failure(FlutterError(Constants.SDK_COMMON_ERROR_CODE, error.message ?: "", "")))
                }
            }
        )
    }

    override fun proceedZaloPayPayment(request: String, zaloPayAPIEnvironment: String?, callback: (Result<String>) -> Unit) {

        PGWSDKHelper.getInstance().proceedZaloPayPayment(
            if (zaloPayAPIEnvironment?.lowercase() == "sandbox".lowercase()) Environment.SANDBOX else Environment.PRODUCTION,
            PaymentProviderBuilder(this.activity).apply {
                transactionResultResponse(JSONHelper.fromJson(request, TransactionResultResponse::class.java))
            }.build(),
            this.response(callback)
        )
    }
}