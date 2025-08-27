import FlutterMacOS
import Foundation

/// macOS implementation of the Flutter Deep Linker plugin
/// 
/// This plugin provides deep linking capabilities for macOS applications
/// with support for custom URL schemes and universal links.
public class FlutterDeepLinkerMacosPlugin: NSObject, FlutterPlugin {
    
    /// Plugin registration method
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "flutter_deep_linker",
            binaryMessenger: registrar.messenger)
        let instance = FlutterDeepLinkerMacosPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
        
        // Register for URL events
        NSWorkspace.shared.notificationCenter.addObserver(
            instance,
            selector: #selector(handleUrlEvent),
            name: NSWorkspace.didActivateApplicationNotification,
            object: nil)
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
            result(nil) // macOS doesn't have initial links like mobile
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
            "path": url.path,
            "queryParameters": url.queryParameters ?? [:]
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
        
        // Launch the URL using NSWorkspace
        let success = NSWorkspace.shared.open(url)
        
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
    
    /// Handle URL events from the system
    @objc private func handleUrlEvent(_ notification: Notification) {
        // Handle URL events when the app becomes active
        // This would typically involve checking for pending URLs
    }
}

// Extension to extract query parameters from URL
extension URL {
    var queryParameters: [String: String]? {
        guard let components = URLComponents(url: self, resolvingAgainstBaseURL: true),
              let queryItems = components.queryItems else { return nil }
        
        var parameters: [String: String] = [:]
        for item in queryItems {
            parameters[item.name] = item.value
        }
        return parameters
    }
}
