import 'package:curfox/infrastructure/models/deposit.dart';
import 'apiService.dart';

class FinanceService {

  static const riderFinanceResource = '/rider/finance';
  static const adminRiderFinanceResource = '/admin/finance/rider';

  static Future<dynamic> fetchRiderFinanceDashboardDetails() async {
    final response = await ApiService.get('$riderFinanceResource/dashboard', 200);
    try {
      return response["data"];
    } catch (e) {
      return response;
    }
  }

  static Future<List<Deposit>> fetchDeposits({ filterQuery = ''}) async {
    final response = await ApiService.get('$adminRiderFinanceResource?$filterQuery&noPagination', 200);
    try {
      List data = response["data"];
      return data.map((data) => Deposit.fromJson(data)).toList();
    } catch (e) {
      print(e);
      return response;
    }
  }
}
