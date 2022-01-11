import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/orders/components/methods/commonFunctions.dart';
import 'package:curfox/screens/orders/orderDelivery.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

import '../../../orderDeliveryPartial.dart';

class DeliveryPending extends StatelessWidget {
  const DeliveryPending({Key? key, required this.waybillNo, required this.refresh, this.progress}) : super(key: key);
  final String waybillNo;
  final Function refresh;
  final dynamic progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(
            "PENDING",
            style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.w900),
          ),
          RoundedButton(
            text: 'PARTIAL DELIVERY',
            buttonColor: AppColors.orange['light']!,
            onPressed: () {
              Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDeliveryPartial(waybillNo: waybillNo, refresh: refresh)));
            },
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RoundedButton(
                text: 'RETURN',
                buttonColor: AppColors.red['light']!,
                onPressed: () {
                  showConfirmDialog(context, () {
                    updateOrderStatus(context, [waybillNo], Constants.orderKeys['returned']!, "Order returned", progress, refresh: refresh, otherDetails: {}, onSuccess: () {
                      Navigator.of(context).pop();
                    });
                  });
                },
              ),
              RoundedButton(
                text: 'DELIVERY',
                buttonColor: AppColors.primary,
                onPressed: () {
                  Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDelivery(waybillNo: waybillNo, refresh: refresh, deliveryKey: Constants.orderKeys['delivered']!)));
                },
              )
            ],
          )
        ],
      ),
    );
  }
}
