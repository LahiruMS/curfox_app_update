class Order {
  final String id;
  final String waybill_number;
  final String order_no;
  final int orderable_id;
  final String orderable_type;
  final String customer_name;
  final String customer_address;
  final String customer_phone;
  final OrderStatus status;
  final OrderCity city;

  Order(
      {required this.id,
      required this.waybill_number,
      required this.order_no,
      required this.orderable_id,
      required this.orderable_type,
      required this.customer_name,
      required this.customer_address,
      required this.customer_phone,
      required this.status,
      required this.city});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
        id: json['id'].toString(),
        waybill_number: json['waybill_number'],
        order_no: json['order_no'],
        orderable_id: json['orderable_id'],
        orderable_type: json['orderable_type'],
        customer_name: json['customer_name'],
        customer_address: json['customer_address'],
        customer_phone: json['customer_phone'],
        status: OrderStatus.fromJson(json['status']),
        city: OrderCity.fromJson(json['city']));
  }
}

class OrderStatus {
  //final int id;
  final String key;
//  final String name;
//  final String description;
//   final bool is_branch_status;
//  final bool is_core_status;
//  final String icon;
  final String color;
//  final String created_at;
//  final String updated_at;

  OrderStatus(
      {
      //required this.id,
      required this.key,
      // required this.name,
      // required this.description,
      // required this.is_branch_status,
      // required this.is_core_status,
      // required this.icon,
      required this.color
      // required this.created_at,
      // required this.updated_at
      });

  factory OrderStatus.fromJson(Map<String, dynamic> json) {
    return OrderStatus(
      // id: json['id'],
      key: json['key'],
      //name: json['name'],
      // description: json['description'],
      // is_branch_status: json['is_branch_status'],
      // is_core_status: json['is_core_status'],
      // icon: json['icon'],
      color: json['color'],
      // created_at: json['created_at'],
      // updated_at: json['updated_at'],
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
