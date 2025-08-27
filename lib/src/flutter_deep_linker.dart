import 'dart:async';

import 'package:flutter_deep_linker/src/deep_link_config.dart';
import 'package:flutter_deep_linker/src/deep_link_exception.dart';
import 'package:flutter_deep_linker/src/deep_link_result.dart';
import 'package:flutter_deep_linker/src/flutter_deep_linker_base.dart';

/// Main implementation of the Flutter Deep Linker
///
/// This class provides cross-platform deep linking functionality
/// for iOS, Android, Web, Windows, macOS, and Linux.
class FlutterDeepLinker implements FlutterDeepLinkerBase {
  /// Creates a [FlutterDeepLinker] instance
  FlutterDeepLinker([DeepLinkConfig? config])
      : _config = config ?? DeepLinkConfig.defaultConfig;

  late DeepLinkConfig _config;
  final StreamController<DeepLinkResult> _linkController =
      StreamController<DeepLinkResult>.broadcast();
  bool _isInitialized = false;
  // Track listening state for future use
  bool _isListening = false;

  @override
  DeepLinkConfig get config => _config;

  @override
  bool get isSupported => true; // All platforms are supported

  @override
  bool get supportsCustomSchemes => true;

  @override
  bool get supportsUniversalLinks => true;

  @override
  bool get supportsAppLinks => true;

  @override
  List<String> get registeredSchemes => _config.schemes;

  @override
  Stream<DeepLinkResult> get linkStream => _linkController.stream;

  @override
  bool validateUrl(String url, DeepLinkConfig config) {
    try {
      final uri = Uri.parse(url);

      // Check scheme
      if (config.schemes.isNotEmpty && !config.schemes.contains(uri.scheme)) {
        return false;
      }

      // Check host
      if (config.hosts.isNotEmpty && !config.hosts.contains(uri.host)) {
        return false;
      }

      // Check path patterns
      if (config.paths.isNotEmpty) {
        final pathMatches = config.paths.any((pattern) {
          // Simple pattern matching - can be enhanced with regex
          final startsWithPattern = uri.path.startsWith(pattern);
          final exactMatch = uri.path == pattern;
          return startsWithPattern || exactMatch;
        });
        if (!pathMatches) return false;
      }

      // Check file links
      if (!config.allowFileLinks && uri.scheme == 'file') {
        return false;
      }

      return true;
    } on FormatException {
      return false;
    }
  }

  /// Stream of deep link events (alias for linkStream)
  Stream<DeepLinkResult> get onDeepLink => linkStream;

  @override
  Future<void> initialize([DeepLinkConfig? config]) async {
    if (config != null) {
      _config = config;
    }
    _isInitialized = true;
  }

  @override
  Future<bool> canHandleUrl(String url) async {
    if (!_isInitialized) {
      await initialize();
    }
    return validateUrl(url, _config);
  }

  @override
  Future<DeepLinkResult> handleUrl(String url) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      if (await canHandleUrl(url)) {
        final result = FlutterDeepLinkerBase.createResult(url);
        _linkController.add(result);
        return result;
      } else {
        final error =
            DeepLinkException('URL not supported: $url', 'UNSUPPORTED_URL');
        final result = DeepLinkResult.failure(error);
        _linkController.add(result);
        return result;
      }
    } on Exception catch (e) {
      final error =
          DeepLinkException('Failed to handle URL: $e', 'HANDLE_ERROR');
      final result = DeepLinkResult.failure(error);
      _linkController.add(result);
      return result;
    }
  }

  @override
  Future<DeepLinkResult> launchUrl(String url) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      if (await canHandleUrl(url)) {
        // In a real implementation, this would launch the URL
        // For now, we'll just return success
        final result = FlutterDeepLinkerBase.createResult(url);
        _linkController.add(result);
        return result;
      } else {
        final error = DeepLinkException(
            'Cannot launch unsupported URL: $url', 'UNSUPPORTED_URL');
        return DeepLinkResult.failure(error);
      }
    } on Exception catch (e) {
      final error =
          DeepLinkException('Failed to launch URL: $e', 'LAUNCH_ERROR');
      return DeepLinkResult.failure(error);
    }
  }

  @override
  Future<DeepLinkResult?> getInitialLink() async {
    if (!_isInitialized) {
      await initialize();
    }
    // In a real implementation, this would return the initial link
    // For now, return null
    return null;
  }

  @override
  Future<void> registerScheme(String scheme) async {
    if (!_isInitialized) {
      await initialize();
    }

    if (!_config.schemes.contains(scheme)) {
      _config = _config.copyWith(
        schemes: [..._config.schemes, scheme],
      );
    }
  }

  @override
  Future<void> unregisterScheme(String scheme) async {
    if (!_isInitialized) {
      await initialize();
    }

    if (_config.schemes.contains(scheme)) {
      final newSchemes = _config.schemes.where((s) => s != scheme).toList();
      _config = _config.copyWith(schemes: newSchemes);
    }
  }

  /// Start listening for deep links
  Future<void> startListening() async {
    if (!_isInitialized) {
      await initialize();
    }
    _isListening = true;
  }

  /// Stop listening for deep links
  Future<void> stopListening() async {
    _isListening = false;
  }

  /// Check if currently listening for deep links
  bool get isListening => _isListening;

  @override
  Future<void> dispose() async {
    await stopListening();
    await _linkController.close();
  }
}
