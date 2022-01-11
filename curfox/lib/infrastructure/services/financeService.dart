import 'apiService.dart';

class FinanceService {

  static const riderFinanceResource = '/rider/finance';

  static Future<dynamic> fetchRiderFinanceDashboardDetails() async {

    final response = await ApiService.get('$riderFinanceResource/dashboard', 200);
    try{
      return response["data"];
    } catch(e) {
      return response;
    }

  }
}
