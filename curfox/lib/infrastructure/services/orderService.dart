import 'dart:convert';
import 'package:curfox/infrastructure/models/order.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:http/http.dart' as http;

class OrderService {
  static Future<List<Order>> fetchOrders({String key = 'All', String day = "Today"}) async {
    try {
      String? token = await CacheService.getJWTToken();
      Map<String, dynamic> queryParameters = {};
      if (key != "All") {
        queryParameters['filter[status]'] = key;
      }
      if (day == 'Today') {
        String today = DateTime.now().toString().substring(0, 10);
        queryParameters['filter[status_date]'] = '$today to $today';
      } else {
        String yesterday = DateTime.now().subtract(Duration(days: 1)).toString().substring(0, 10);
        queryParameters['filter[status_date]'] = '$yesterday to $yesterday';
      }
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
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderPath}/$orderID'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == 200) {
        final jsonResponseData = responseJson["data"];
        Order order = Order.fromJson(jsonResponseData);
        return order;
      } else {
        print(response.statusCode);
        throw new Exception(responseJson['message']);
      }
    } catch (e) {
      print(e);
      throw new Exception(e);
    }
  }

  static Future<String> updateOrderStatus(List<String> waybillNumbers, String statusKey) async {
    try {
      String? token = await CacheService.getJWTToken();
      Map data = {
        "waybill_numbers": waybillNumbers,
        "status_key": statusKey,
      };
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderStatusPath}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: data,
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == 200) {
        return "Success";
      } else {
        print(response.statusCode);
        print(responseJson['message']);
        return "False";
      }
    } catch (e) {
      print(e);
      throw new Exception(e);
    }
  }
}
