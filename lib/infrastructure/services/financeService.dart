import 'package:curfox/infrastructure/models/deposit.dart';
import 'apiService.dart';

class FinanceService {

  static const _riderFinanceResource = '/rider/finance';
  static const _adminRiderFinanceResource = '/admin/finance/rider';

  static Future<dynamic> fetchRiderFinanceDashboardDetails() async {
    final response = await ApiService.get('$_riderFinanceResource/dashboard', 200);
    try {
      return response["data"];
    } catch (e) {
      return response;
    }
  }

  static Future<dynamic> fetchDeposits(filterQuery, { page = 1, perPage = 10, noPagination = false}) async {
    return await ApiService.get('$_adminRiderFinanceResource?$filterQuery&page=$page&paginate=$perPage${noPagination?'&noPagination':''}', 200);
  }
}
