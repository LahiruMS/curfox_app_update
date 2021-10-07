import 'dart:convert';
import 'dart:io';

import 'package:curfox/models/order.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
class ApiService {
  // Read value

  static Future<List<Order>> fetchOrders() async {
    final storage = new FlutterSecureStorage();
    String? jdktoken = await storage.read(key: 'token');
    String? token = jdktoken;
   // "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiYWY3Njg4NTQyMmRlMzA0YTg2NDNhNDgzZmMyYzc1ZDkyMTI3NzVjYWNlNDg2NGVhZDAyMzQxMjEwMTczOGVlNGNiMjk2ZDE0NDY2MjUwODQiLCJpYXQiOjE2MzM1NzIxMTkuMjg3Mzg2LCJuYmYiOjE2MzM1NzIxMTkuMjg3MzkxLCJleHAiOjE2NjUxMDgxMTkuMjg0MDc4LCJzdWIiOiIxIiwic2NvcGVzIjpbXX0.EZpnYRIgvpS95dKP9zEulYlXKllWXq-b53iCN4LebwWVPp9Tc1QNhUqWXpcO0QGfhz6dySc50LtOdyGKe-I2kjqeKwb77OB6OV_6nsmWfYCi7e1AJ_6sZ2ql2AhRl3pe1pvMq230ku8S6trB-QjizTWpCE38vvndFRFEyLs5pPonfIY9ERNoPwbrwMOZNbQP_HjcDHlBLDcDgz2VMoM-z8cwlxQ2kf4CcisS1fe9EyMmk_2_8h8FzazcnT6N3oAoCHsE7fs3TRxnDqX2Y_nrxU6WLuCXTeT85I30IRn40p2NLd2sX-Tism1oitN-yhaU4RtbXVeKqZ_WwszPuaVI8CZGvVF6wdP-yXxTktVRUamUCv1Ue63_a1I_1s-dQpyg8bwLYI-9cEPbLKrt8Jw3-GKVo0g1eVcAWcs0Vi8b1lPL47p3dhY-tJV2RBFw0Bnku-HEa8DTwt2HMNzDo4dLwjq3An7OpW-rSFQy3jEaLJpT5LqYjoEQcwrflx-OepKKPqTUMjhnCAjNoSquHG0dclbHid1W9lNzQZVSbMpTFEWTR0IB1kl5_TpZ0bwif5uTxddRHH60Qw6m2dFvlsWGWyCHsMtJYx52uLGwplvZ8s1xHDu8j9oCFKIgrcBwlvap-E5d-_-u-Q5EGfo1uL6tkMrJ5ATjhsCIc_XKDMBKFPA";
    final response = await http.get(
      Uri.parse('https://curfox.dev-api.curfox.com/api/admin/order'),
      // Send authorization headers to the backend.
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      List jsonResponseData = jsonResponse["data"];

      return jsonResponseData.map((data) => new Order.fromJson(data)).toList();
    } else {
      throw Exception('Error');
    }
  }

  static Future<List<Order>> fetchTotalPickedUps() async {
    String token =
        "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiYWY3Njg4NTQyMmRlMzA0YTg2NDNhNDgzZmMyYzc1ZDkyMTI3NzVjYWNlNDg2NGVhZDAyMzQxMjEwMTczOGVlNGNiMjk2ZDE0NDY2MjUwODQiLCJpYXQiOjE2MzM1NzIxMTkuMjg3Mzg2LCJuYmYiOjE2MzM1NzIxMTkuMjg3MzkxLCJleHAiOjE2NjUxMDgxMTkuMjg0MDc4LCJzdWIiOiIxIiwic2NvcGVzIjpbXX0.EZpnYRIgvpS95dKP9zEulYlXKllWXq-b53iCN4LebwWVPp9Tc1QNhUqWXpcO0QGfhz6dySc50LtOdyGKe-I2kjqeKwb77OB6OV_6nsmWfYCi7e1AJ_6sZ2ql2AhRl3pe1pvMq230ku8S6trB-QjizTWpCE38vvndFRFEyLs5pPonfIY9ERNoPwbrwMOZNbQP_HjcDHlBLDcDgz2VMoM-z8cwlxQ2kf4CcisS1fe9EyMmk_2_8h8FzazcnT6N3oAoCHsE7fs3TRxnDqX2Y_nrxU6WLuCXTeT85I30IRn40p2NLd2sX-Tism1oitN-yhaU4RtbXVeKqZ_WwszPuaVI8CZGvVF6wdP-yXxTktVRUamUCv1Ue63_a1I_1s-dQpyg8bwLYI-9cEPbLKrt8Jw3-GKVo0g1eVcAWcs0Vi8b1lPL47p3dhY-tJV2RBFw0Bnku-HEa8DTwt2HMNzDo4dLwjq3An7OpW-rSFQy3jEaLJpT5LqYjoEQcwrflx-OepKKPqTUMjhnCAjNoSquHG0dclbHid1W9lNzQZVSbMpTFEWTR0IB1kl5_TpZ0bwif5uTxddRHH60Qw6m2dFvlsWGWyCHsMtJYx52uLGwplvZ8s1xHDu8j9oCFKIgrcBwlvap-E5d-_-u-Q5EGfo1uL6tkMrJ5ATjhsCIc_XKDMBKFPA";
    final response = await http.get(
      Uri.parse('https://curfox.dev-api.curfox.com/api/admin/order'),
      // Send authorization headers to the backend.
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      List jsonResponseData = jsonResponse["data"];

      return jsonResponseData.map((data) => new Order.fromJson(data)).toList();
    } else {
      throw Exception('Error');
    }
  }
}
