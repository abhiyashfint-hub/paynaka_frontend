// lib/config/api_config.dart

class ApiConfig {
  // 🌍 Base URL of your backend API
  static const String BASE_URL = 'https://jsonplaceholder.typicode.com';

  // 🔗 Example Endpoints
  static const String SEND_OTP = '$BASE_URL/posts'; // Just a placeholder
  static const String VERIFY_OTP = '$BASE_URL/users/1';
  static const String USER_PROFILE = '$BASE_URL/users/1';

  // 🕒 Timeout duration
  static const Duration TIMEOUT = Duration(seconds: 20);

  // 🧾 Default headers
  static Map<String, String> getHeaders({String? token}) {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }
}
