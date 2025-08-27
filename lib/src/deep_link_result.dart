import 'package:flutter_deep_linker/src/deep_link_exception.dart';

/// Result of a deep link operation
class DeepLinkResult {
  /// Creates a [DeepLinkResult] with the given parameters
  const DeepLinkResult({
    required this.success,
    this.url,
    this.scheme,
    this.host,
    this.path,
    this.queryParameters,
    this.error,
  });

  /// Creates a successful result
  factory DeepLinkResult.success({
    required String url,
    String? scheme,
    String? host,
    String? path,
    Map<String, String>? queryParameters,
  }) =>
      DeepLinkResult(
        success: true,
        url: url,
        scheme: scheme,
        host: host,
        path: path,
        queryParameters: queryParameters,
      );

  /// Creates a failed result
  factory DeepLinkResult.failure(DeepLinkException error) => DeepLinkResult(
        success: false,
        error: error,
      );

  /// Whether the deep link operation was successful
  final bool success;

  /// The full URL that was processed
  final String? url;

  /// The scheme part of the URL (e.g., 'https', 'myapp')
  final String? scheme;

  /// The host part of the URL
  final String? host;

  /// The path part of the URL
  final String? path;

  /// Query parameters as a map
  final Map<String, String>? queryParameters;

  /// Error information if the operation failed
  final DeepLinkException? error;
}
