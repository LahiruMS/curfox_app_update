import 'dart:convert';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:http/http.dart' as http;

class SettingService {

  static const settingResource = '/api/admin/settings';

  static Future<dynamic> fetchBusinessSettingDetails() async {
    try {
      String? token = await CacheService.getJWTToken();
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}$settingResource/business'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == 200) {
        return responseJson["data"];
      } else {
        return Future.error(responseJson['message']);
      }
    } catch (e) {
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
    }
  }
}
