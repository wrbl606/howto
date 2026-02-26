import 'dart:io';

/// Resolves token, model, and base URL from CLI options and environment.
class Config {
  Config({
    required this.token,
    required this.model,
    this.baseUrl,
  });

  final String token;
  final String model;
  /// When set (e.g. Ollama), requests use this base URL instead of Mistral API.
  final String? baseUrl;

  static const String tokenEnvKey = 'HOWTO_TOKEN';
  static const String modelEnvKey = 'HOWTO_MODEL';
  static const String baseUrlEnvKey = 'HOWTO_BASE_URL';
  static const String defaultModel = 'codestral-latest';

  /// Resolves token from [optionToken] (CLI) or env HOWTO_TOKEN.
  /// Returns null if neither is set.
  static String? resolveToken(String? optionToken) {
    if (optionToken != null && optionToken.isNotEmpty) return optionToken;
    return Platform.environment[tokenEnvKey];
  }

  /// Resolves model from [optionModel] (CLI), env HOWTO_MODEL, or default.
  static String resolveModel(String? optionModel) {
    if (optionModel != null && optionModel.isNotEmpty) return optionModel;
    return Platform.environment[modelEnvKey] ?? defaultModel;
  }

  /// Resolves base URL from [optionBaseUrl] (CLI) or env HOWTO_BASE_URL.
  /// Returns null if neither is set (use Mistral default). No trailing slash.
  static String? resolveBaseUrl(String? optionBaseUrl) {
    if (optionBaseUrl != null && optionBaseUrl.isNotEmpty) {
      return optionBaseUrl.endsWith('/')
          ? optionBaseUrl.substring(0, optionBaseUrl.length - 1)
          : optionBaseUrl;
    }
    final env = Platform.environment[baseUrlEnvKey];
    if (env == null || env.isEmpty) return null;
    return env.endsWith('/') ? env.substring(0, env.length - 1) : env;
  }

  /// Creates config from parsed options. Throws if token is missing (when not using a custom base URL).
  static Config fromOptions({
    String? tokenOption,
    String? modelOption,
    String? baseUrlOption,
  }) {
    final baseUrl = resolveBaseUrl(baseUrlOption);
    final token = resolveToken(tokenOption);
    if (token == null || token.isEmpty) {
      if (baseUrl == null) {
        throw ConfigException(
          'Mistral API token is required. Set $tokenEnvKey or use -t/--token.',
        );
      }
      // Ollama and other local APIs often don't require a token.
      // Use a placeholder so the client still receives an apiKey.
    }
    return Config(
      token: token ?? 'ollama',
      model: resolveModel(modelOption),
      baseUrl: baseUrl,
    );
  }
}

class ConfigException implements Exception {
  ConfigException(this.message);
  final String message;
  @override
  String toString() => message;
}
