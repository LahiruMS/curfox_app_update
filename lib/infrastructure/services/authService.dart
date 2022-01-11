import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'apiService.dart';

class AuthService {

  static String loginResource = "/staff/login";
  static String resetPasswordResource = "/admin/staff/change-password";

  static Future<String?> login(email, password) async {
    Map payload = { 'email': email, 'password': password };
    final response = await ApiService.post('$loginResource', 200, payload);
    try {
      Map<String, dynamic> user = response['user'];
      String token = response['token'];
      await CacheService.savePref('token', token);
      await CacheService.savePref('user', jsonEncode(user));
      await CacheService.savePref('loggedIn', 'true');
      await CacheService.savePref('userPassword', password);
      return 'Success';
    } catch (e) {
      return response;
    }
  }

  static Future<String?> resetPassword(String oldPassword, String currentPassword, String confirmPassword) async {
    Map payload = { 'old_password': oldPassword, 'password': currentPassword, 'password_confirmation': confirmPassword };
    return await ApiService.post('$resetPasswordResource', 200, payload, onSuccess: () async {
      await CacheService.savePref('userPassword', confirmPassword);
      return 'Success';
    });
  }
}
