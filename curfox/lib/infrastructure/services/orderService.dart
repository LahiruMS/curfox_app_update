import 'dart:convert';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/order.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/infrastructure/models/orderReview.dart';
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
        print(responseJson['message']);
        return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
      }
    } catch (e) {
      print(e);
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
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
        return Future.error(responseJson['message']);
      }
    } catch (e) {
      print(e);
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
    }
  }

  static Future<String?> updateStatus(List<String> waybillNumbers, String statusKey, dynamic otherDetails) async {
    try {
      String? token = await CacheService.getJWTToken();
      Map data = {
        "waybill_numbers": waybillNumbers,
        "status_key": statusKey,
        "other_details": otherDetails,
      };
      print(data);
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderStatusPath}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == 202) {
        return "Success";
      } else {
        print(response.statusCode);
        print(responseJson['message']);
        return Constants.errorMessages['CURFOX-ERROR-DEFAULT'];
      }
    } catch (e) {
      print(e);
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
    }
  }

  static Future<List<OrderRemark>> getRemarks(String orderID) async {
    try {
      String? token = await CacheService.getJWTToken();
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderReviewPath.replaceAll("orderID", orderID)}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == 200) {
        List jsonResponseData = responseJson["data"];
        List<OrderRemark> reviews = jsonResponseData.map((data) => OrderRemark.fromJson(data)).toList();
        return reviews;
      } else {
        print(response.statusCode);
        print(responseJson['message']);
        return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
      }
    } catch (e) {
      print(e);
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
    }
  }

  static Future<String?> addRemark(String orderID, String remark) async {
    try {
      String? token = await CacheService.getJWTToken();
      Map data = {
        'remark': remark,
      };
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderReviewPath.replaceAll("orderID", orderID)}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
      );
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == 201) {
        return "Success";
      } else {
        print(response.statusCode);
        print(responseJson['message']);
        return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
      }
    } catch (e) {
      print(e);
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
    }
  }
}
