import 'dart:async';

import 'package:flutter_deep_linker/src/deep_link_config.dart';
import 'package:flutter_deep_linker/src/deep_link_exception.dart';
import 'package:flutter_deep_linker/src/deep_link_result.dart';

/// Base class for deep linking functionality across all platforms
abstract class FlutterDeepLinkerBase {
  /// Creates a [FlutterDeepLinkerBase] instance
  const FlutterDeepLinkerBase();

  /// Configuration for deep linking behavior
  DeepLinkConfig get config;

  /// Whether the platform supports deep linking
  bool get isSupported;

  /// Whether the platform supports custom schemes
  bool get supportsCustomSchemes;

  /// Whether the platform supports universal links
  bool get supportsUniversalLinks;

  /// Whether the platform supports app links
  bool get supportsAppLinks;

  /// Initialize the deep linker with the given configuration
  Future<void> initialize([DeepLinkConfig? config]);

  /// Check if a URL can be handled by this deep linker
  Future<bool> canHandleUrl(String url);

  /// Handle a deep link URL
  Future<DeepLinkResult> handleUrl(String url);

  /// Launch a URL using the deep linker
  Future<DeepLinkResult> launchUrl(String url);

  /// Get the initial deep link that launched the app
  Future<DeepLinkResult?> getInitialLink();

  /// Stream of deep link events
  Stream<DeepLinkResult> get linkStream;

  /// Register a custom scheme handler
  Future<void> registerScheme(String scheme);

  /// Unregister a custom scheme handler
  Future<void> unregisterScheme(String scheme);

  /// Get all registered schemes
  List<String> get registeredSchemes;

  /// Dispose resources
  Future<void> dispose();

  /// Parse a URL into its components
  static Map<String, dynamic> parseUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return {
        'scheme': uri.scheme,
        'host': uri.host,
        'path': uri.path,
        'queryParameters': uri.queryParameters,
        'fragment': uri.fragment,
        'port': uri.port,
        'userInfo': uri.userInfo,
      };
    } on FormatException {
      throw DeepLinkException('Invalid URL format: $url', 'INVALID_URL');
    }
  }

  /// Validate a URL against the configuration
  bool validateUrl(String url, DeepLinkConfig config) =>
      _validateUrlInternal(url, config);

  bool _validateUrlInternal(String url, DeepLinkConfig config) =>
      _validateUrlLogic(url, config);

  bool _validateUrlLogic(String url, DeepLinkConfig config) {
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

  /// Create a deep link result from a URL
  static DeepLinkResult createResult(String url, {DeepLinkException? error}) =>
      _createResultInternal(url, error: error);

  static DeepLinkResult _createResultInternal(String url,
      {DeepLinkException? error}) {
    if (error != null) {
      return DeepLinkResult.failure(error);
    }

    try {
      final uri = Uri.parse(url);
      final hasQueryParams = uri.queryParameters.isNotEmpty;
      return DeepLinkResult.success(
        url: url,
        scheme: uri.scheme,
        host: uri.host,
        path: uri.path,
        queryParameters: hasQueryParams ? uri.queryParameters : null,
      );
    } on FormatException {
      return DeepLinkResult.failure(
        DeepLinkException('Failed to parse URL: $url', 'PARSE_ERROR'),
      );
    }
  }
}
