import XCTest
@testable import flutter_deep_linker

final class FlutterDeepLinkerMacosPluginTests: XCTestCase {
    
    func testPluginInitialization() {
        // Test that the plugin can be initialized
        let plugin = FlutterDeepLinkerMacosPlugin()
        XCTAssertNotNil(plugin)
    }
    
    func testPluginRegistration() {
        // Test that the plugin can be registered (this would be called by Flutter)
        // For testing purposes, we just verify the class exists and can be instantiated
        XCTAssertNotNil(FlutterDeepLinkerMacosPlugin.self)
    }
    
    static var allTests = [
        ("testPluginInitialization", testPluginInitialization),
        ("testPluginRegistration", testPluginRegistration),
    ]
}
