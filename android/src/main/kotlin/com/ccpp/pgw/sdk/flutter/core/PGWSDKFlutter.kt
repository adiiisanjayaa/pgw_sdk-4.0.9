package com.ccpp.pgw.sdk.flutter.core

import android.content.Context
import com.ccpp.pgw.sdk.android.builder.PGWSDKParamsBuilder
import com.ccpp.pgw.sdk.android.builder.TransactionResultRequestBuilder
import com.ccpp.pgw.sdk.android.builder.UniversalPaymentBuilder
import com.ccpp.pgw.sdk.android.builder.UserAddressBuilder
import com.ccpp.pgw.sdk.android.callback.APIResponseCallback
import com.ccpp.pgw.sdk.android.core.PGWSDK
import com.ccpp.pgw.sdk.android.enums.APIEnvironment
import com.ccpp.pgw.sdk.android.model.PaymentCode
import com.ccpp.pgw.sdk.android.model.UserBillingAddress
import com.ccpp.pgw.sdk.android.model.UserShippingAddress
import com.ccpp.pgw.sdk.android.model.api.CancelTransactionRequest
import com.ccpp.pgw.sdk.android.model.api.CancelTransactionResponse
import com.ccpp.pgw.sdk.android.model.api.CustomerTokenInfoRequest
import com.ccpp.pgw.sdk.android.model.api.CustomerTokenInfoResponse
import com.ccpp.pgw.sdk.android.model.api.ExchangeRateRequest
import com.ccpp.pgw.sdk.android.model.api.ExchangeRateResponse
import com.ccpp.pgw.sdk.android.model.api.LoyaltyPointInfoRequest
import com.ccpp.pgw.sdk.android.model.api.LoyaltyPointInfoResponse
import com.ccpp.pgw.sdk.android.model.api.PaymentNotificationRequest
import com.ccpp.pgw.sdk.android.model.api.PaymentNotificationResponse
import com.ccpp.pgw.sdk.android.model.api.PaymentOptionDetailRequest
import com.ccpp.pgw.sdk.android.model.api.PaymentOptionDetailResponse
import com.ccpp.pgw.sdk.android.model.api.PaymentOptionRequest
import com.ccpp.pgw.sdk.android.model.api.PaymentOptionResponse
import com.ccpp.pgw.sdk.android.model.api.SystemInitializationRequest
import com.ccpp.pgw.sdk.android.model.api.SystemInitializationResponse
import com.ccpp.pgw.sdk.android.model.api.TransactionResultRequest
import com.ccpp.pgw.sdk.android.model.api.TransactionResultResponse
import com.ccpp.pgw.sdk.android.model.api.TransactionStatusRequest
import com.ccpp.pgw.sdk.android.model.api.TransactionStatusResponse
import com.ccpp.pgw.sdk.android.model.api.UserPreferenceRequest
import com.ccpp.pgw.sdk.android.model.api.UserPreferenceResponse
import com.ccpp.pgw.sdk.flutter.helper.SDKHelper
import org.json.JSONObject

class PGWSDKFlutter(private val context: Context) : PGWApi {

    private fun <T> response(callback: (Result<String>) -> Unit) = object : APIResponseCallback<T> {

        override fun onResponse(response: T) {

            callback.invoke(Result.success(SDKHelper.toJson(response)))
        }

        override fun onFailure(error: Throwable) {

            callback.invoke(Result.failure(FlutterError(Constants.SDK_COMMON_ERROR_CODE, error.message ?: "", "")))
        }
    }

    override fun initialize(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.initialize(PGWSDKParamsBuilder.parse(this.context, request))

        callback(Result.success(SDKHelper.toJson(HashMap<String, Any>())))
    }

    override fun clientId(): String = PGWSDK.getInstance().clientId

    override fun configuration(): String = PGWSDK.getInstance().configuration

    override fun paymentOption(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().paymentOption(PaymentOptionRequest.parse(request), this.response(callback))
    }

    override fun paymentOptionDetail(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().paymentOptionDetail(PaymentOptionDetailRequest.parse(request), this.response(callback))
    }

    override fun proceedTransaction(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().proceedTransaction(TransactionResultRequest.parse(request), this.response(callback))
    }

    override fun customerTokenInfo(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().customerTokenInfo(CustomerTokenInfoRequest.parse(request), this.response(callback))
    }

    override fun exchangeRate(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().exchangeRate(ExchangeRateRequest.parse(request), this.response(callback))
    }

    override fun userPreference(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().userPreference(UserPreferenceRequest.parse(request), this.response(callback))
    }

    override fun transactionStatus(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().transactionStatus(TransactionStatusRequest.parse(request), this.response(callback))
    }

    override fun systemInitialization(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().systemInitialization(SystemInitializationRequest.parse(request), this.response(callback))
    }

    override fun paymentNotification(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().paymentNotification(PaymentNotificationRequest.parse(request), this.response(callback))
    }

    override fun cancelTransaction(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().cancelTransaction(CancelTransactionRequest.parse(request), this.response(callback))
    }

    override fun loyaltyPointInfo(request: String, callback: (Result<String>) -> Unit) {

        PGWSDK.getInstance().loyaltyPointInfo(LoyaltyPointInfoRequest.parse(request), this.response(callback))
    }
}