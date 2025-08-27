/// Advanced deep linking with custom schemes and universal links for Flutter.
///
/// This package provides comprehensive deep linking
/// capabilities across all major
/// platforms:
/// - **iOS**: Custom URL schemes and Universal Links + SPM support
/// - **Android**: Custom URL schemes and App Links
/// - **Web**: Browser-based deep linking (WASM compatible)
/// - **Windows**: Windows-specific deep linking
/// - **macOS**: macOS-specific deep linking + SPM support
/// - **Linux**: Linux-specific deep linking
///
/// Features:
/// - Custom URL scheme support
/// - Universal/App Links support
/// - Full WASM compatibility for web (Flutter web is inherently
///   WASM compatible)
/// - Swift Package Manager support for macOS
/// - Cross-platform API
/// - Comprehensive error handling
/// - Type-safe configuration
///
/// ## Getting Started
///
/// ```dart
/// import 'package:flutter_deep_linker/flutter_deep_linker.dart';
///
/// // Configure deep linking
/// final config = DeepLinkConfig(
///   schemes: ['myapp', 'https', 'http'],
///   hosts: ['example.com'],
/// );
///
/// // Initialize deep linking
/// final deepLinker = FlutterDeepLinker(config);
/// ```
library flutter_deep_linker;

export 'src/deep_link_config.dart';
export 'src/deep_link_exception.dart';
export 'src/deep_link_result.dart';
export 'src/flutter_deep_linker.dart';
export 'src/flutter_deep_linker_base.dart';
export 'src/flutter_deep_linker_web.dart';
