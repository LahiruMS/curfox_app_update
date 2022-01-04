import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:http_parser/http_parser.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/order.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/infrastructure/models/orderReview.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:http/http.dart' as http;

class OrderService {
  static Future<List<Order>> fetchOrders({String key = 'All'}) async {
    try {
      String? token = await CacheService.getJWTToken();
      Map<String, dynamic> queryParameters = {"noPagination": ''};
      if (key != "All") {
        queryParameters['filter[status]'] = key;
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
        String firstKey = '';
        responseJson['message'].forEach((key, value) {
          if(firstKey == ''){
            firstKey = key;
          }
        });
        try {
          return responseJson['message'][firstKey]['error'];
        } catch(err) {
          return Constants.errorMessages['CURFOX-ERROR-DEFAULT'];
        }
      }
    } catch (e) {
      print(e);
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
    }
  }

  static Future<String?> deliverOrder(List<String> waybillNumbers, String statusKey, dynamic otherDetails, File signature) async {
    try {
      String? token = await CacheService.getJWTToken();
      Map<String, String> headers = {
        "Content-Type": "multipart/form-data; boundary=<calculated when request is sent>",
        'Authorization': 'Bearer $token',
      };

      String extension = p.extension(signature.path);
      final request = http.MultipartRequest('POST', Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderStatusPath}'));
      request.headers.addAll(headers);
      request.fields.addAll({
        'status_key': statusKey,
        'other_details[receiver_name]': otherDetails['receiver_name'],
        'other_details[receiver_id]': otherDetails['receiver_id'],
        'waybill_numbers[]': waybillNumbers[0],
      });

      request.files.add(await http.MultipartFile.fromPath(
        'file',
        signature.path,
        contentType: new MediaType("image", extension),
      ));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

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

  static Future<dynamic> fetchOrderSummary() async {
    try {
      String? token = await CacheService.getJWTToken();
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orderPath}/summary'),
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
        print(response.statusCode);
        return Future.error(responseJson['message']);
      }
    } catch (e) {
      print(e);
      return Future.error(Constants.errorMessages['CURFOX-ERROR-DEFAULT']!);
    }
  }
}
