import 'package:curfox_app/helpers/colors.dart';
import 'package:curfox_app/helpers/constants.dart';
import 'package:curfox_app/screens/orders/components/circleDone.dart';
import 'package:curfox_app/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox_app/screens/orders/statusUpdate/delivery.dart';
import 'package:curfox_app/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class PickedUp extends StatelessWidget {
  const PickedUp({Key? key, required this.waybillNo, required this.refresh, this.progress}) : super(key: key);
  final String waybillNo;
  final Function refresh;
  final dynamic progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "PICKED UP",
                style: TextStyle(color: AppColors.primary, fontSize: 35, fontWeight: FontWeight.w900),
              ),
              CircleDone(),
            ],
          ),
          Row(
            children: [
              RoundedButton(
                  text: 'DISPATCH',
                  buttonColor: AppColors.red['light']!,
                  onPressed: () {
                    updateOrderStatus(context, [waybillNo], Constants.orderKeys['dispatched']!, "Order dispatched", progress, refresh: refresh, otherDetails: {}, onSuccess: () {});
                  }),
              SizedBox(width: 10),
              RoundedButton(
                  text: 'DELIVER',
                  buttonColor: AppColors.primary,
                  horizontalPadding: 35,
                  onPressed: () {
                    Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDelivery(waybillNos: [waybillNo], refresh: refresh, deliveryKey: Constants.orderKeys['delivered-pickup']!)));
                  }),
              Spacer(),
            ],
          )
        ],
      ),
    );
  }
}
