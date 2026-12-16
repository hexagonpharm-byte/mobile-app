/// Set at build time with --dart-define; nothing is hard-coded here.
abstract final class ApiConfig {
  static const baseUrl = String.fromEnvironment('API_BASE_URL');

  /// The public ("publishable") key. It only allows what the database rules allow.
  static const publicKey = String.fromEnvironment('API_PUBLIC_KEY');
}
