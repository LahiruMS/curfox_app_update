class OrderRemark {
  final int id;
  final int orderID;
  final String remark;
  final dynamic remarkedBy;
  final String createdAt;

  OrderRemark(this.id, this.orderID, this.remark, this.remarkedBy, this.createdAt);

  factory OrderRemark.fromJson(Map<String, dynamic> json) => _$OrderReviewFromJson(json);
}

OrderRemark _$OrderReviewFromJson(Map<String, dynamic> json) {
  return OrderRemark(
    json["id"] as int,
    json["order_id"] as int,
    json["remark"] as String,
    json["remarkedBy"] as dynamic,
    json["created_at"] as String,
  );
}
