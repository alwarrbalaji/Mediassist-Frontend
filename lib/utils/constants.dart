class AppConstants {
  // ── Change this to your deployed URL when live ──
  static const String baseUrl = 'http://10.0.2.2:8080/api';
  // 10.0.2.2 = Android emulator localhost
  // Use your machine IP (e.g. 192.168.1.5) for a real device

  static const String registerEndpoint = '$baseUrl/auth/register';
  static const String loginEndpoint    = '$baseUrl/auth/login';
  static const String analyzeEndpoint  = '$baseUrl/symptoms/analyze';
  static const String historyEndpoint  = '$baseUrl/history';

  static const String tokenKey = 'jwt_token';
  static const String userEmailKey = 'user_email';
  static const String userNameKey  = 'user_name';
}
