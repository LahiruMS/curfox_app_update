import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class ConfirmPickup extends StatelessWidget {
  const ConfirmPickup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(
            "PENDING",
            style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w900),
          ),
          SizedBox(
            height: 10,
          ),
          RoundedButton(text: 'CONFIRM PICKUP', buttonColor: AppColors.blue['light']!, onPressed: () {})
        ],
      ),
    );
  }
}
