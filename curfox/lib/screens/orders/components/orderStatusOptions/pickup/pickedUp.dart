import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/components/orderStatusOptions/components/circleDone.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class PickedUp extends StatelessWidget {
  const PickedUp({Key? key}) : super(key: key);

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
              RoundedButton(text: 'DISPATCH', buttonColor: AppColors.red['light']!, onPressed: () {}),
              Spacer(),
            ],
          )
        ],
      ),
    );
  }
}
