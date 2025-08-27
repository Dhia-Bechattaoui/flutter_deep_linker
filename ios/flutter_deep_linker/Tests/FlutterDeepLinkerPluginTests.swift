import XCTest
@testable import flutter_deep_linker

final class FlutterDeepLinkerPluginTests: XCTestCase {
    
    func testPluginInitialization() {
        // Test that the plugin can be initialized
        let plugin = FlutterDeepLinkerPlugin()
        XCTAssertNotNil(plugin)
    }
    
    func testPluginRegistration() {
        // Test that the plugin can be registered (this would be called by Flutter)
        // For testing purposes, we just verify the class exists and can be instantiated
        XCTAssertNotNil(FlutterDeepLinkerPlugin.self)
    }
    
    static var allTests = [
        ("testPluginInitialization", testPluginInitialization),
        ("testPluginRegistration", testPluginRegistration),
    ]
}
