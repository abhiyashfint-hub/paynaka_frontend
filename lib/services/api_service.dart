import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/user_model.dart';
import '../config/api_config.dart';
import 'package:demo/config/api_config.dart';


class ApiService {
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  String? _authToken;

  void setAuthToken(String token) {
    _authToken = token;
  }

  void clearAuthToken() {
    _authToken = null;
  }

  // Example 1: Send OTP
  Future<Map<String, dynamic>> sendOTP(String phoneNumber) async {
    try {
      print('📞 Calling API: ${ApiConfig.SEND_OTP}');
      print('📱 Phone: $phoneNumber');

      final response = await http
          .post(
            Uri.parse(ApiConfig.SEND_OTP),
            headers: ApiConfig.getHeaders(),
            body: jsonEncode({'phone_number': phoneNumber}),
          )
          .timeout(ApiConfig.TIMEOUT);

      print('✅ Response Status: ${response.statusCode}');
      print('📦 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        return {
          'success': true,
          'data': jsonDecode(response.body),
        };
      } else {
        return {
          'success': false,
          'error': 'Failed to send OTP: ${response.statusCode}',
        };
      }
    } catch (e) {
      print('❌ Error: $e');
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }

  // Example 2: Get User Profile
  Future<Map<String, dynamic>> getUserProfile() async {
    try {
      print('👤 Fetching user profile...');
      
      final response = await http
          .get(
            Uri.parse(ApiConfig.USER_PROFILE),
            headers: ApiConfig.getHeaders(token: _authToken),
          )
          .timeout(ApiConfig.TIMEOUT);

      print('Response: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'user': User.fromJson(data['user']),
        };
      } else {
        return {
          'success': false,
          'error': 'Failed to fetch profile',
        };
      }
    } catch (e) {
      print('❌ Error: $e');
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }

  // Example 3: Verify OTP
  Future<Map<String, dynamic>> verifyOTP(String phoneNumber, String otp) async {
    try {
      final response = await http
          .post(
            Uri.parse(ApiConfig.VERIFY_OTP),
            headers: ApiConfig.getHeaders(),
            body: jsonEncode({
              'phone_number': phoneNumber,
              'otp': otp,
            }),
          )
          .timeout(ApiConfig.TIMEOUT);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        if (data['token'] != null) {
          setAuthToken(data['token']);
        }

        return {
          'success': true,
          'token': data['token'],
          'user': User.fromJson(data['user']),
        };
      } else {
        return {
          'success': false,
          'error': 'Invalid OTP',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }
}