import 'dart:io';
import 'package:curfox/infrastructure/services/apiService.dart';
import 'package:curfox/infrastructure/models/order.dart';
import 'package:curfox/infrastructure/models/orderReview.dart';

class OrderService {

  static String orderPath = "/admin/order";
  static String riderOrderPath = "/rider/order";

  static Future<List<Order>> fetchOrders(filterQuery) async {
    final response = await ApiService.get('$riderOrderPath?$filterQuery&noPagination', 200);
    try {
      List data = response["data"];
      return data.map((data) => Order.fromJson(data)).toList();
    } catch (e) {
      print(e);
      return response;
    }
  }

  static Future<Order> fetchOrderByID(String orderID) async {
    final response = await ApiService.get('$riderOrderPath/$orderID', 200);
    try {
      return Order.fromJson(response["data"]);
    } catch (e) {
      return response;
    }
  }

  static Future<String?> updateStatus(List<String> waybillNumbers, String statusKey, dynamic otherDetails) async {
    Map payload = {"waybill_numbers": waybillNumbers, "status_key": statusKey, "other_details": otherDetails};
    return await ApiService.post('$orderPath/status-update', 202, payload, onSuccess: () => 'Success');
  }

  static Future<String?> deliverOrder(List<String> waybillNumbers, String statusKey, dynamic otherDetails, File signature) async {
    Map payload = {'status_key': statusKey, 'other_details[receiver_name]': otherDetails['receiver_name'], 'other_details[receiver_id]': otherDetails['receiver_id'], 'waybill_numbers[]': waybillNumbers[0] };
    return await ApiService.post('$orderPath/status-update', 202, payload, onSuccess: () => 'Success', formData: true, file: signature);
  }

  static Future<List<OrderRemark>> getRemarks(String orderID) async {
    final response = await ApiService.get('$orderPath/$orderID/remark', 200);
    try {
      List data = response["data"];
      return data.map((data) => OrderRemark.fromJson(data)).toList();
    } catch (e) {
      return response;
    }
  }

  static Future<String?> addRemark(String orderID, String remark) async {
    Map payload = { 'remark': remark };
    return await ApiService.post('$orderPath/$orderID/remark', 201, payload,onSuccess: () => 'Success');
  }

  static Future<dynamic> fetchOrderSummary() async {
    final response = await ApiService.get('$riderOrderPath/summary', 200);
    try{
      return response["data"];
    } catch(e) {
      return response;
    }
  }
}
