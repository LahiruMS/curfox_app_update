import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:http/http.dart' as http;

class AuthService {
  static Future<String?> login(email, password) async {
    Map data = {
      'email': email,
      'password': password,
    };
    final response = await http.post(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.loginPath}'),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/x-www-form-urlencoded",
      },
      body: data,
      encoding: Encoding.getByName("utf-8"),
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> responseJson = jsonDecode(response.body);
      Map<String, dynamic> user = responseJson['user'];
      String token = responseJson['token'];
      await CacheService.savePref('token', token);
      await CacheService.savePref('user', jsonEncode(user));
      await CacheService.savePref('loggedIn', 'true');
      await CacheService.savePref('userPassword', password);
      return 'Success';
    } else if (response.statusCode == 401) {
      return 'Invalid credentials';
    } else {
      return Constants.errorMessages['CURFOX-ERROR-DEFAULT'];
    }
  }

  static Future<String?> resetPassword(String oldPassword, String currentPassword, String confirmPassword) async {
    Map data = {
      'old_password': oldPassword,
      'password': currentPassword,
      'password_confirmation': confirmPassword,
    };
    String? token = await CacheService.getJWTToken();
    final response = await http.post(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.loginPath}'),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/x-www-form-urlencoded",
        'Authorization': 'Bearer $token',
      },
      body: data,
      encoding: Encoding.getByName("utf-8"),
    );

    if (response.statusCode == 200) {
      await CacheService.savePref('userPassword', confirmPassword);
      return 'Success';
    } else if (response.statusCode == 401) {
      return 'Unauthorized';
    } else {
      return Constants.errorMessages['CURFOX-ERROR-DEFAULT'];
    }
  }
}
