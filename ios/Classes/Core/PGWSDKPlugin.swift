import Flutter
import UIKit

public class PGWSDKPlugin: NSObject, FlutterPlugin {
    
    public static func register(with registrar: FlutterPluginRegistrar) {

        let messenger: FlutterBinaryMessenger = registrar.messenger()
      
        PGWApiSetup.setUp(binaryMessenger: messenger, api: PGWSDKFlutter())
        PGWHelperApiSetup.setUp(binaryMessenger: messenger, api: PGWSDKHelperFlutter())
    }
}
