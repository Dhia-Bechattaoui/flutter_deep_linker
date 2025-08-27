import Flutter
import Foundation

/// iOS implementation of the Flutter Deep Linker plugin
/// 
/// This plugin provides deep linking capabilities for iOS applications
/// with support for custom URL schemes and universal links.
public class FlutterDeepLinkerPlugin: NSObject, FlutterPlugin {
    
    /// Plugin registration method
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "flutter_deep_linker",
            binaryMessenger: registrar.messenger)
        let instance = FlutterDeepLinkerPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
    
    /// Handle method calls from Flutter
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "initialize":
            result(nil)
        case "canHandleUrl":
            if let args = call.arguments as? [String: Any],
               let url = args["url"] as? String {
                let canHandle = canHandleUrl(url)
                result(canHandle)
            } else {
                result(FlutterError(code: "INVALID_ARGUMENTS", 
                                  message: "URL parameter is required", 
                                  details: nil))
            }
        case "handleUrl":
            if let args = call.arguments as? [String: Any],
               let url = args["url"] as? String {
                handleUrl(url, result: result)
            } else {
                result(FlutterError(code: "INVALID_ARGUMENTS", 
                                  message: "URL parameter is required", 
                                  details: nil))
            }
        case "launchUrl":
            if let args = call.arguments as? [String: Any],
               let url = args["url"] as? String {
                launchUrl(url, result: result)
            } else {
                result(FlutterError(code: "INVALID_ARGUMENTS", 
                                  message: "URL parameter is required", 
                                  details: nil))
            }
        case "getInitialLink":
            result(nil) // iOS initial links are handled differently
        case "registerScheme":
            if let args = call.arguments as? [String: Any],
               let scheme = args["scheme"] as? String {
                registerScheme(scheme)
                result(nil)
            } else {
                result(FlutterError(code: "INVALID_ARGUMENTS", 
                                  message: "Scheme parameter is required", 
                                  details: nil))
            }
        case "unregisterScheme":
            if let args = call.arguments as? [String: Any],
               let scheme = args["scheme"] as? String {
                unregisterScheme(scheme)
                result(nil)
            } else {
                result(FlutterError(code: "INVALID_ARGUMENTS", 
                                  message: "Scheme parameter is required", 
                                  details: nil))
            }
        default:
            result(FlutterMethodNotImplemented)
        }
    }
    
    /// Check if the plugin can handle a specific URL
    private func canHandleUrl(_ urlString: String) -> Bool {
        guard let url = URL(string: urlString) else { return false }
        
        // Check if it's a custom scheme
        if url.scheme != nil && url.scheme != "http" && url.scheme != "https" {
            return true
        }
        
        // Check if it's a supported domain (you can customize this)
        let supportedDomains = ["example.com", "myapp.com"]
        return supportedDomains.contains(url.host ?? "")
    }
    
    /// Handle a deep link URL
    private func handleUrl(_ urlString: String, result: @escaping FlutterResult) {
        guard let url = URL(string: urlString) else {
            result(FlutterError(code: "INVALID_URL", 
                              message: "Invalid URL format", 
                              details: nil))
            return
        }
        
        // Process the URL and return success
        let response: [String: Any] = [
            "success": true,
            "url": urlString,
            "scheme": url.scheme ?? "",
            "host": url.host ?? "",
            "path": url.path
        ]
        
        result(response)
    }
    
    /// Launch a URL
    private func launchUrl(_ urlString: String, result: @escaping FlutterResult) {
        guard let url = URL(string: urlString) else {
            result(FlutterError(code: "INVALID_URL", 
                              message: "Invalid URL format", 
                              details: nil))
            return
        }
        
        // Launch the URL using UIApplication
        let success = UIApplication.shared.open(url)
        
        if success {
            let response: [String: Any] = [
                "success": true,
                "url": urlString
            ]
            result(response)
        } else {
            result(FlutterError(code: "LAUNCH_FAILED", 
                              message: "Failed to launch URL", 
                              details: nil))
        }
    }
    
    /// Register a custom URL scheme
    private func registerScheme(_ scheme: String) {
        // In a real implementation, you would register the scheme with the system
        // For now, we'll just log it
        print("Registered scheme: \(scheme)")
    }
    
    /// Unregister a custom URL scheme
    private func unregisterScheme(_ scheme: String) {
        // In a real implementation, you would unregister the scheme with the system
        // For now, we'll just log it
        print("Unregistered scheme: \(scheme)")
    }
}
