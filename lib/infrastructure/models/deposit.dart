import 'package:curfox/infrastructure/models/status.dart';

class Deposit {
  final int id;
  final String refNo;
  final double depositAmount;
  final double commission;
  final Status status;
  final bool isReversed;
  final String transactionNo;
  final String depositDate;

  Deposit(this.id, this.refNo, this.depositAmount, this.commission, this.status, this.isReversed, this.transactionNo, this.depositDate);

  factory Deposit.fromJson(Map<String, dynamic> json) => _$DepositFromJson(json);
}

Deposit _$DepositFromJson(Map<String, dynamic> json) {
  return Deposit(
    json["id"] as int,
    json['ref_no'] as String,
    json['deposit_amount'] as double,
    json['commission'] as double,
    json['status'] as Status,
    json['is_reversed_deposit'] as bool,
    json['transaction_number'] as String,
    json['deposit_date'] as String,
  );
}
