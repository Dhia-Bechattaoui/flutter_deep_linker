/// Configuration for deep linking behavior
class DeepLinkConfig {
  /// Creates a [DeepLinkConfig] with the given parameters
  const DeepLinkConfig({
    this.schemes = const [],
    this.hosts = const [],
    this.paths = const [],
    this.allowExternalLinks = false,
    this.allowCustomSchemes = true,
    this.allowUniversalLinks = true,
    this.allowAppLinks = true,
    this.allowWebLinks = true,
    this.allowFileLinks = false,
    this.maxRedirects = 5,
    this.timeout = const Duration(seconds: 30),
  });

  /// List of allowed URL schemes (e.g., ['https', 'http', 'myapp'])
  final List<String> schemes;

  /// List of allowed host names
  final List<String> hosts;

  /// List of allowed path patterns
  final List<String> paths;

  /// Whether to allow external links (links outside the app)
  final bool allowExternalLinks;

  /// Whether to allow custom scheme links (e.g., myapp://)
  final bool allowCustomSchemes;

  /// Whether to allow universal links (iOS) and app links (Android)
  final bool allowUniversalLinks;

  /// Whether to allow app links (Android)
  final bool allowAppLinks;

  /// Whether to allow web links
  final bool allowWebLinks;

  /// Whether to allow file:// links
  final bool allowFileLinks;

  /// Maximum number of redirects to follow
  final int maxRedirects;

  /// Timeout for deep link operations
  final Duration timeout;

  /// Creates a copy of this config with the given fields replaced
  DeepLinkConfig copyWith({
    List<String>? schemes,
    List<String>? hosts,
    List<String>? paths,
    bool? allowExternalLinks,
    bool? allowCustomSchemes,
    bool? allowUniversalLinks,
    bool? allowAppLinks,
    bool? allowWebLinks,
    bool? allowFileLinks,
    int? maxRedirects,
    Duration? timeout,
  }) =>
      DeepLinkConfig(
        schemes: schemes ?? this.schemes,
        hosts: hosts ?? this.hosts,
        paths: paths ?? this.paths,
        allowExternalLinks: allowExternalLinks ?? this.allowExternalLinks,
        allowCustomSchemes: allowCustomSchemes ?? this.allowCustomSchemes,
        allowUniversalLinks: allowUniversalLinks ?? this.allowUniversalLinks,
        allowAppLinks: allowAppLinks ?? this.allowAppLinks,
        allowWebLinks: allowWebLinks ?? this.allowWebLinks,
        allowFileLinks: allowFileLinks ?? this.allowFileLinks,
        maxRedirects: maxRedirects ?? this.maxRedirects,
        timeout: timeout ?? this.timeout,
      );

  /// Default configuration that allows most common deep link types
  static const DeepLinkConfig defaultConfig = DeepLinkConfig(
    schemes: ['https', 'http'],
  );

  /// Configuration for development/testing that allows all link types
  static const DeepLinkConfig development = DeepLinkConfig(
    schemes: ['https', 'http', 'myapp', 'test'],
    allowExternalLinks: true,
    allowFileLinks: true,
  );
}
