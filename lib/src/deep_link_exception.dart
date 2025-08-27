/// Exception thrown when deep linking operations fail
class DeepLinkException implements Exception {
  /// Creates a [DeepLinkException] with the given [message] and optional [code]
  const DeepLinkException(this.message, [this.code]);

  /// The error message describing what went wrong
  final String message;

  /// Optional error code for programmatic error handling
  final String? code;

  @override
  String toString() {
    if (code != null) {
      return 'DeepLinkException($code): $message';
    }
    return 'DeepLinkException: $message';
  }
}
