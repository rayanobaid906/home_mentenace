import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.101:5154/api/',
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<Response> login(String email, String password) async {
    return await dio.post(
      'Auth/login',
      data: {'email': email, 'password': password},
    );
  }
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
}
