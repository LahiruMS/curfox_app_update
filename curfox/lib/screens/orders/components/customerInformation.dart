import 'package:curfox/infrastructure/models/order.dart';
import 'package:flutter/material.dart';

class CustomerInformation extends StatelessWidget {
  const CustomerInformation({Key? key, required this.order}) : super(key: key);
  final Order? order;

  Widget buildInfoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          order!.waybillNo,
          style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w900),
        ),
        SizedBox(height: 25),
        buildInfoRow("Date", order!.status.updatedAt.substring(0, 10)),
        SizedBox(height: 5),
        buildInfoRow("Customer Name", order!.customerName),
        SizedBox(height: 5),
        buildInfoRow("Delivery \nAddress", order!.customerAddress),
        SizedBox(height: 5),
        buildInfoRow("Phone Number", order!.customerPhone),
        SizedBox(height: 5),
        buildInfoRow("City", order!.city.name),
        SizedBox(height: 30),
      ],
    );
  }
}
