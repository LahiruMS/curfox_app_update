class Order {
  final String id;
  final String waybillNo;
  final String orderNo;
  final int orderableID;
  final String orderableType;
  final String customerName;
  final String customerAddress;
  final String customerPhone;
  final int cod;
  final OrderStatus status;
  final OrderCity city;
  final List<dynamic> remarks;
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
      status: OrderStatus.fromJson(json['status']),
      city: OrderCity.fromJson(json['destination_city']),
      remarks: json['remark'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class OrderStatus {
  final String key;
  final String name;
  final String description;
  final String color;
  final String createdAt;
  final String updatedAt;

  OrderStatus({required this.key, required this.name, required this.description, required this.color, required this.createdAt, required this.updatedAt});

  factory OrderStatus.fromJson(Map<String, dynamic> json) {
    return OrderStatus(
      key: json['key'],
      name: json['name'],
      description: json['description'],
      color: json['color'],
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
