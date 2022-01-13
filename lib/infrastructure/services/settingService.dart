import 'apiService.dart';

class SettingService {

  static const settingResource = '/admin/settings';

  static Future<dynamic> fetchBusinessSettingDetails() async {
    final response = await ApiService.get('$settingResource/business', 200);
    try{
      return response["data"];
    } catch(e) {
      return response;
    }
  }
}
