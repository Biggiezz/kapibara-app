/// Cấu hình Base URL và các đường dẫn API của ứng dụng.
abstract final class ApiEndpoints {
  /// Base URL mặc định, có thể ghi đè khi build bằng:
  /// `--dart-define=BASE_URL=https://api.example.com`
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://api.kapibara.app/v1',
  );

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';

  // User
  static const String profile = '/users/me';
}
