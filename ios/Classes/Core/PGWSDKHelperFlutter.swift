//
//  PGWSDKHelperFlutter.swift
//  Runner
//
//  Created by DavidBilly on 24/5/23.
//

import Foundation
import Flutter
import PGW
import PGWHelper
@_implementationOnly import zpdk

class PGWSDKHelperFlutter: PGWHelperApi {
    
    private let tag = "PGWSDKHelperFlutter"
    
    private func response<T>(_ completion: @escaping (Result<String, Error>) -> Void) -> PaymentResultResponse<T> {
        
        return { (response: T) in
            
            completion(Result.success(JSONSerializer.toJson(response)))
        }
    }
    
    private func error(_ completion: @escaping (Result<String, Error>) -> Void) -> APIFailure {
        
        return { (error: NSError) in

            completion(Result.failure(FlutterError(code: String(error.code), message: error.domain, details: "")))
        }
    }
    
    func supportApplePayPayment(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        let paymentProviderRequest: PaymentProviderRequest = PaymentProviderBuilder()
                                                            .paymentProvider(PaymentProvider.parse(request))
                                                            .build()

        PGWSDKHelper.shared.supportApplePayPayment(paymentProviderRequest: paymentProviderRequest, self.response(completion), self.error(completion))
    }
    
    func proceedApplePayPayment(request: String, fx: String?, completion: @escaping (Result<String, Error>) -> Void) {

        var paymentProviderBuilder = PaymentProviderBuilder().paymentProvider(PaymentProvider.parse(request))

        if fx != nil {

            paymentProviderBuilder = paymentProviderBuilder.fxRate(FXRate.parse(fx))
        }

        PGWSDKHelper.shared.proceedApplePayPayment(paymentProviderRequest: paymentProviderBuilder.build(), self.response(completion), self.error(completion))
    }
    
    func supportGooglePayPayment(request: String, googlePayAPIEnvironment: Int64?, completion: @escaping (Result<String, Error>) -> Void) {
        
        completion(Result.failure(FlutterError(code: Constants.SDK_COMMON_ERROR_CODE, message: Constants.GOOGLE_PAY_UNSUPPORTED, details: "")))
    }
    
    func proceedGooglePayPayment(request: String, fx: String?, googlePayAPIEnvironment: Int64?, completion: @escaping (Result<String, Error>) -> Void) {
        
        completion(Result.failure(FlutterError(code: Constants.SDK_COMMON_ERROR_CODE, message: Constants.GOOGLE_PAY_UNSUPPORTED, details: "")))
    }
    
    func proceedDeepLinkPayment(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        let paymentProviderRequest: PaymentProviderRequest = PaymentProviderBuilder()
                                                            .transactionResultResponse(TransactionResultResponse.deserialize(request))
                                                            .build()

        PGWSDKHelper.shared.proceedDeepLinkPayment(paymentProviderRequest: paymentProviderRequest, { (response: DeepLinkPaymentResultResponse) in
 
            if((response.responseCode == DeepLinkPaymentResponseCode.OpenAppWithDataSuccess)
               || (response.responseCode == DeepLinkPaymentResponseCode.OpenAppWithFallbackDataSuccess)
               || (response.responseCode == DeepLinkPaymentResponseCode.RetryOpenAppWithFallbackData)) {

                print("\(self.tag) --> \(response.responseCode) :: \(response.responseDescription)")
            } else {

                completion(Result.success(JSONSerializer.toJson(response)))
            }
        }, self.error(completion))
    }

    func proceedZaloPayPayment(request: String, zaloPayAPIEnvironment: String?, completion: @escaping (Result<String, Error>) -> Void) {

        let paymentProviderRequest: PaymentProviderRequest = PaymentProviderBuilder()
                                                            .transactionResultResponse(TransactionResultResponse.deserialize(request))
                                                            .build()

        let apiEnvironment = zaloPayAPIEnvironment?.lowercased() == "sandbox".lowercased() ? ZPZPIEnvironment.sandbox.rawValue : ZPZPIEnvironment.production.rawValue

        PGWSDKHelper.shared.proceedZaloPayPayment(zaloPayAPIEnvironment: apiEnvironment, paymentProviderRequest, self.response(completion), self.error(completion))
    }
}
