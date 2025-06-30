import 'dart:async';
import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/infrastructure/services/staffService.dart';
import 'apiService.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';

class AuthService {
  static String _loginResource = "/staff/login";
  static String _resetPasswordResource = "/admin/staff/change-password";

  static Future<String?> login(email, password) async {
  print("🔐 Starting login process...");
  print("📧 Email: $email");
  print("🌐 API URL: ${ApiConfig.baseUrl}");
  print("🏢 Tenant: ${ApiConfig.tenant}");
  
  Map payload = {'email': email, 'password': password};
  
  try {
    print("📤 Sending login request...");
    final response = await ApiService.post('$_loginResource', 200, payload);
    print("📥 Login response received: $response");
    
    if (response is String) {
      print("❌ Login failed with message: $response");
      return response;
    }
    
    Map<String, dynamic> user = response['user'];
    String token = response['token'];
    
    print("✅ Login successful for user: ${user['email']}");
    
    await CacheService.savePref('token', token);
    await CacheService.savePref('user', jsonEncode(user));
    await CacheService.savePref('loggedIn', 'true');
    await CacheService.savePref('userPassword', password);
    
    try {
      await StaffService.updateFCMToken();
      print("✅ FCM token updated successfully");
    } catch (e) {
      print("⚠️ FCM token update failed: $e");
      // Don't fail login if FCM fails
    }
    
    return 'Success';
  } catch (e) {
    print("❌ Login error: $e");
    return 'An error occurred while logging in: $e';
  }
}


  static Future<String?> resetPassword(String oldPassword,
      String currentPassword, String confirmPassword) async {
    Map payload = {
      'old_password': oldPassword,
      'password': currentPassword,
      'password_confirmation': confirmPassword
    };
    return await ApiService.post('$_resetPasswordResource', 200, payload,
        onSuccess: () async {
      await CacheService.savePref('userPassword', confirmPassword);
      return 'Success';
    });
  }
}
