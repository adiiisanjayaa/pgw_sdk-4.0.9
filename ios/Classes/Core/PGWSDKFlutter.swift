//
//  PGWSDKFlutter.swift
//  Runner
//
//  Created by DavidBilly on 18/5/23.
//

import Foundation
import Flutter
import PGW

class PGWSDKFlutter: PGWApi {
    
    private func error(_ completion: @escaping (Result<String, Error>) -> Void) -> APIFailure {
        
        return { (error: NSError) in

            completion(Result.failure(FlutterError(code: String(error.code), message: error.domain, details: "")))
        }
    }
    
    func initialize(request: String, completion: @escaping (Result<String, Error>) -> Void) {

        PGWSDK.initialize(params: PGWSDKParamsBuilder.parse(request))

        completion(Result.success([String: Any]().toJson()))
    }
    
    func clientId() throws -> String {

        return PGWSDK.shared.clientId()
    }

    func configuration() throws -> String {
        
        return PGWSDK.shared.configuration()
    }
    
    func paymentOption(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        PGWSDK.shared.paymentOption(paymentOptionRequest: PaymentOptionRequest.parse(request), { (response: PaymentOptionResponse) in

            completion(Result.success(PaymentOptionResponse.parse(response)))
        }, self.error(completion))
    }
    
    func paymentOptionDetail(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        PGWSDK.shared.paymentOptionDetail(paymentOptionDetailRequest: PaymentOptionDetailRequest.parse(request), { (response: PaymentOptionDetailResponse) in
            
            completion(Result.success(PaymentOptionDetailResponse.parse(response)))
        }, self.error(completion))
    }
    
    func proceedTransaction(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        PGWSDK.shared.proceedTransaction(transactionResultRequest: TransactionResultRequest.parse(request), { (response: TransactionResultResponse) in
            
            completion(Result.success(TransactionResultResponse.parse(response)))
        }, self.error(completion))
    }
    
    func customerTokenInfo(request: String, completion: @escaping (Result<String, Error>) -> Void) {
 
        PGWSDK.shared.customerTokenInfo(customerTokenInfoRequest: CustomerTokenInfoRequest.parse(request), { (response: CustomerTokenInfoResponse) in
            
            completion(Result.success(CustomerTokenInfoResponse.parse(response)))
        }, self.error(completion))
    }
    
    func exchangeRate(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        PGWSDK.shared.exchangeRate(exchangeRateRequest: ExchangeRateRequest.parse(request), { (response: ExchangeRateResponse) in
            
            completion(Result.success(ExchangeRateResponse.parse(response)))
        }, self.error(completion))
    }
    
    func userPreference(request: String, completion: @escaping (Result<String, Error>) -> Void) {

        PGWSDK.shared.userPreference(userPreferenceRequest: UserPreferenceRequest.parse(request), { (response: UserPreferenceResponse) in
            
            completion(Result.success(UserPreferenceResponse.parse(response)))
        }, self.error(completion))
    }
    
    func transactionStatus(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        PGWSDK.shared.transactionStatus(transactionStatusRequest: TransactionStatusRequest.parse(request), { (response: TransactionStatusResponse) in
            
            completion(Result.success(TransactionStatusResponse.parse(response)))
        }, self.error(completion))
    }
    
    func systemInitialization(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        PGWSDK.shared.systemInitialization(systemInitializationRequest: SystemInitializationRequest.parse(request), { (response: SystemInitializationResponse) in
            
            completion(Result.success(SystemInitializationResponse.parse(response)))
        }, self.error(completion))
    }
    
    func paymentNotification(request: String, completion: @escaping (Result<String, Error>) -> Void) {
 
        PGWSDK.shared.paymentNotification(paymentNotificationRequest: PaymentNotificationRequest.parse(request), { (response: PaymentNotificationResponse) in
            
            completion(Result.success(PaymentNotificationResponse.parse(response)))
        }, self.error(completion))
    }
    
    func cancelTransaction(request: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        PGWSDK.shared.cancelTransaction(cancelTransactionRequest: CancelTransactionRequest.parse(request), { (response: CancelTransactionResponse) in
            
            completion(Result.success(CancelTransactionResponse.parse(response)))
        }, self.error(completion))
    }
    
    func loyaltyPointInfo(request: String, completion: @escaping (Result<String, Error>) -> Void) {

        PGWSDK.shared.loyaltyPointInfo(loyaltyPointInfoRequest: LoyaltyPointInfoRequest.parse(request), { (response: LoyaltyPointInfoResponse) in
            
            completion(Result.success(LoyaltyPointInfoResponse.parse(response)))
        }, self.error(completion))
    }
}
