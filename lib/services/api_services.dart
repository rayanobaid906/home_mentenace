import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.101:5154/api/',
      headers: {
        'Content-Type': 'application/json',
      },
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  // =========================
  // 🔐 LOGIN
  // =========================
  Future<Response> login(String email, String password) async {
    return await dio.post(
      'Auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );
  }

  // =========================
  // 📝 REGISTER
  // =========================
  Future<Response> register(
    String fullName,
    String email,
    String phoneNumber,
    String password,
  ) async {
    return await dio.post(
      'Auth/register',
      data: {
        'fullName': fullName,
        'email': email,
        'phoneNumber': phoneNumber,
        'password': password,
      },
    );
  }

  // =========================
  // 📧 VERIFY EMAIL (OTP)
  // =========================
  Future<Response> verifyEmail(
    String email,
    String code,
  ) async {
    return await dio.post(
      'Auth/verify-email',
      data: {
        'email': email,
        'code': code,
      },
    );
  }

  // =========================
  // 🚪 LOGOUT (optional backend)
  // =========================
  Future<Response> logout() async {
    return await dio.post('Auth/logout');
  }
}