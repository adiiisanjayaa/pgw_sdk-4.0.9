//
//  SDKHelper.swift
//  Runner
//
//  Created by DavidBilly on 26/5/23.
//

import Foundation
import Flutter
import PGW

class SDKHelper { }

extension FlutterError: Error { }

extension Dictionary {

    func toJson() -> String {

        do {

            var options: JSONSerialization.WritingOptions = [.prettyPrinted]
            
            if #available(iOS 13.0, *) {
                
                options.insert(.withoutEscapingSlashes)
            }
            
            let data = try JSONSerialization.data(withJSONObject: self, options: options)
            if let string = String(data: data, encoding: .utf8) {

                return string
            }
        } catch { }
        
        return "{}"
    }
}
