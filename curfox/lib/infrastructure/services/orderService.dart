import 'dart:convert';
import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:http/http.dart' as http;

class OrderService {
  static Future<List<Order>> fetchOrders({String key = 'All'}) async {
    String? token = await CacheService.getJWTToken();
    final response = await http.get(
      Uri.parse('${ApiConstants.orders}${key != 'All' ? '/operation?status_key=$key' : ''}'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    Map<String, dynamic> responseJson = json.decode(response.body);
    if (response.statusCode == 200) {
      List jsonResponseData = responseJson["data"];
      return jsonResponseData.map((data) => new Order.fromJson(data)).toList();
    } else {
      print(response.statusCode);
      throw new Exception(responseJson['message']);
    }
  }
}
