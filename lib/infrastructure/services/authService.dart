// import 'dart:async';
// import 'dart:convert';
// import 'package:curfox/helpers/cacheService.dart';
// import 'package:curfox/infrastructure/services/staffService.dart';
// import 'apiService.dart';
// import 'package:curfox/infrastructure/services/apiConfig.dart';

// class AuthService {
//   static String _loginResource = "/staff/login";
//   static String _resetPasswordResource = "/admin/staff/change-password";

//   static Future<String?> login(email, password) async {
  
//   Map payload = {'email': email, 'password': password};
  
//   try {
//     final response = await ApiService.post('$_loginResource', 200, payload);
    
//     if (response is String) {
//       return response;
//     }
    
//     Map<String, dynamic> user = response['user'];
//     String token = response['token'];
    
    
//     await CacheService.savePref('token', token);
//     await CacheService.savePref('user', jsonEncode(user));
//     await CacheService.savePref('loggedIn', 'true');
//     await CacheService.savePref('userPassword', password);
    
//     try {
//       await StaffService.updateFCMToken();
//     } catch (e) {
//     }
    
//     return 'Success';
//   } catch (e) {
//     return 'An error occurred while logging in: $e';
//   }
// }


//   static Future<String?> resetPassword(String oldPassword,
//       String currentPassword, String confirmPassword) async {
//     Map payload = {
//       'old_password': oldPassword,
//       'password': currentPassword,
//       'password_confirmation': confirmPassword
//     };
//     return await ApiService.post('$_resetPasswordResource', 200, payload,
//         onSuccess: () async {
//       await CacheService.savePref('userPassword', confirmPassword);
//       return 'Success';
//     });
//   }
// }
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
  
  Map payload = {'email': email, 'password': password};
  
  try {
    final response = await ApiService.post('$_loginResource', 200, payload);
    
    if (response is String) {
      return response;
    }
    
    Map<String, dynamic> user = response['user'];
    String token = response['token'];
    
    
    await CacheService.savePref('token', token);
    await CacheService.savePref('user', jsonEncode(user));
    await CacheService.savePref('loggedIn', 'true');
    await CacheService.savePref('userPassword', password);
    
    try {
      await StaffService.updateFCMToken();
    } catch (e) {
      return 'An error occurred while logging in';
    }
    
    return 'Success';
  } catch (e) {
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

