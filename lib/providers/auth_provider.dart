import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
// import 'hoe/services/api_service.dart';
import 'package:home_maintenance/services/api_services.dart';
import 'package:home_maintenance/services/token_services.dart';

class AuthProvider extends ChangeNotifier {

  final ApiService apiService = ApiService();

  bool isLoading = false;
Future<bool> login(String email, String password) async {

  try {

    isLoading = true;
    notifyListeners();

    final response = await apiService.login(email, password);

    print(response.data);
    await TokenService.saveToken(response.data['accessToken']);
await TokenService.saveRefreshToken(response.data['refreshToken']);

    return true;

  } catch (e) {

    print("LOGIN ERROR: $e");

    return false;

  } finally {

    isLoading = false;
    notifyListeners();
  }
}


//___________________________________________


Future<bool> register(
  String fullName,
  String email,
  String phoneNumber,
  String password,
) async {

  try {

    isLoading = true;
    notifyListeners();

    final response = await apiService.register(
      fullName,
      email,
      phoneNumber,
      password,
    );

    print(response.data);
    print("REGISTER SUCCESS");

    return true;

  } catch (e) {

    print("REGISTER ERROR:");
print(e.toString());

    return false;

  } finally {

    isLoading = false;
    notifyListeners();
  }
}
 Future<bool> verifyEmail(
  String email,
  String code,
) async {

  try {

    isLoading = true;
    notifyListeners();

    final response = await apiService.verifyEmail(
      email,
      code,
    );

    print(response.data);
    

    return true;

  } catch (e) {

    print("VERIFY ERROR: $e");

    return false;

  } finally {

    isLoading = false;
    notifyListeners();
  }
}
Future<void> logout() async {
  try {
    // 1. call backend logout (optional)
    await apiService.logout();
  } catch (e) {
    print("LOGOUT API ERROR: $e");
  }

  // 2. clear local storage (Hive)
  final box = Hive.box('authBox');
  await box.clear();

  notifyListeners();
}
}
