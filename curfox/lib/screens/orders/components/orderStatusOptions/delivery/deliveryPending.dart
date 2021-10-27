import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/delivery/orderDelivery.dart';
import 'package:curfox/screens/orders/delivery/orderReturn.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class DeliveryPending extends StatelessWidget {
  const DeliveryPending({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(
            "PENDING",
            style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w900),
          ),
          RoundedButton(
            text: 'PARTIAL DELIVERY?',
            buttonColor: AppColors.orange['light']!,
            onPressed: (){},
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RoundedButton(
                text: 'RETURN',
                buttonColor: AppColors.blue['dark']!,
                onPressed: () => {
                  Navigator.push(context, MaterialPageRoute(builder: (_) {
                    return OrderReturn();
                  })),
                },
              ),
              RoundedButton(
                text: 'DELIVERY',
                buttonColor: AppColors.blue['dark']!,
                onPressed: () => {
                  Navigator.push(context, MaterialPageRoute(builder: (_) {
                    return OrderDelivery();
                  })),
                },
              )
            ],
          )
        ],
      ),
    );
  }
}
