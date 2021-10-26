import 'dart:convert';
import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:http/http.dart' as http;

class OrderService {
  static Future<List<Order>> fetchOrders({String key = 'All'}) async {
    try {
      String? token = await CacheService.getJWTToken();
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderPath}${key != 'All' ? '/operation?status_key=$key' : ''}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      print(response.statusCode);
      if (response.statusCode == 200) {
        List jsonResponseData = responseJson["data"];
        List<Order> orders = jsonResponseData.map((data) => Order.fromJson(data)).toList();
        return orders;
      } else {
        print(response.statusCode);
        throw new Exception(responseJson['message']);
      }
    } catch (e) {
      print(e);
      throw new Exception(e);
    }
  }

  static Future<Order> fetchOrderByID(String orderID) async {
    try {
      String? token = await CacheService.getJWTToken();
      var queryParameters = {
        'order_id': orderID,
      };
      var uri = Uri.https(ApiConstants.baseUrl.replaceAll('https://', ''), ApiConstants.orderPath, queryParameters);
      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == 200) {
        List jsonResponseData = responseJson["data"];
        List<Order> orders = jsonResponseData.map((data) => Order.fromJson(data)).toList();
        return orders.first;
      } else {
        print(response.statusCode);
        throw new Exception(responseJson['message']);
      }
    } catch (e) {
      print(e);
      throw new Exception(e);
    }
  }
}
