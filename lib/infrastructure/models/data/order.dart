
import 'package:curfox/infrastructure/models/data/status.dart';

class Order {
  final String id;
  final String waybillNo;
  final String orderNo;
  final int orderableID;
  final String orderableType;
  final String customerName;
  final String customerAddress;
  final String customerPhone;
  final dynamic cod;
  final Status status;
  final OrderCity? city;
  final dynamic remarks;
  final int riderSortIndex;
  final String createdAt;
  final String updatedAt;

  Order(
      {required this.id,
      required this.waybillNo,
      required this.orderNo,
      required this.orderableID,
      required this.orderableType,
      required this.customerName,
      required this.customerAddress,
      required this.customerPhone,
      required this.cod,
      required this.status,
      required this.city,
      required this.remarks,
      required this.riderSortIndex,
      required this.createdAt,
      required this.updatedAt});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'].toString(),
      waybillNo: json['waybill_number'],
      orderNo: json['order_no'] != null ? json['order_no'] : '---',
      orderableID: json['orderable_id'],
      orderableType: json['orderable_type'],
      customerName: json['customer_name'],
      customerAddress: json['customer_address'],
      customerPhone: json['customer_phone'],
      cod: json['cod'],
      status: Status.fromJson(json['status']),
      city: json['destination_city'] != null ? OrderCity.fromJson(json['destination_city']) : null,
      remarks: json['remark'],
      riderSortIndex: json['rider_sort_index'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class OrderCity {
  final int id;
  final String name;

  OrderCity({required this.id, required this.name});

  factory OrderCity.fromJson(Map<String, dynamic> json) {
    return OrderCity(
      id: json['id'],
      name: json['name'],
    );
  }
}
