import 'package:hive/hive.dart';

class TokenService {
  static final Box box = Hive.box('authBox');

  // Save token
  static Future<void> saveToken(String token) async {
    await box.put('accessToken', token);
  }

  // Get token
  static String? getToken() {
    return box.get('accessToken');
  }

  // Save refresh token (اختياري)
  static Future<void> saveRefreshToken(String token) async {
    await box.put('refreshToken', token);
  }

  static String? getRefreshToken() {
    return box.get('refreshToken');
  }

  // Logout (IMPORTANT 🔥)
  static Future<void> clearTokens() async {
    await box.clear();
  }
}