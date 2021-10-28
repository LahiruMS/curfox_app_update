class Order {
  final String id;
  final String waybillNo;
  final String orderNo;
  final int orderableID;
  final String orderableType;
  final String customerName;
  final String customerAddress;
  final String customerPhone;
  final OrderStatus status;
  final OrderCity city;

  Order(
      {required this.id,
      required this.waybillNo,
      required this.orderNo,
      required this.orderableID,
      required this.orderableType,
      required this.customerName,
      required this.customerAddress,
      required this.customerPhone,
      required this.status,
      required this.city});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
        id: json['id'].toString(),
        waybillNo: json['waybill_number'],
        orderNo: json['order_no'],
        orderableID: json['orderable_id'],
        orderableType: json['orderable_type'],
        customerName: json['customer_name'],
        customerAddress: json['customer_address'],
        customerPhone: json['customer_phone'],
        status: OrderStatus.fromJson(json['status']),
        city: OrderCity.fromJson(json['city']));
  }
}

class OrderStatus {
  //final int id;
  final String key;
  final String name;
//  final String description;
//   final bool is_branch_status;
//  final bool is_core_status;
//  final String icon;
  final String color;
  final String createdAt;
  final String updatedAt;

  OrderStatus(
      {
      //required this.id,
      required this.key,
      required this.name,
      // required this.description,
      // required this.is_branch_status,
      // required this.is_core_status,
      // required this.icon,
      required this.color,
      required this.createdAt,
      required this.updatedAt});

  factory OrderStatus.fromJson(Map<String, dynamic> json) {
    return OrderStatus(
      // id: json['id'],
      key: json['key'],
      name: json['name'],
      // description: json['description'],
      // is_branch_status: json['is_branch_status'],
      // is_core_status: json['is_core_status'],
      // icon: json['icon'],
      color: json['color'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class OrderCity {
  //final int id;
  final String name;
//  final String name;

  OrderCity(
      {
      //required this.id,
      required this.name
      // required this.name,
      // required this.description,

      // required this.created_at,
      // required this.updated_at
      });

  factory OrderCity.fromJson(Map<String, dynamic> json) {
    return OrderCity(
      // id: json['id'],
      name: json['name'],
      // name: json['name'],

      // created_at: json['created_at'],
      // updated_at: json['updated_at'],
    );
  }
}
