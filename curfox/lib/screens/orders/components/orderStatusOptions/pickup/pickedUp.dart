import 'package:curfox/helpers/colors.dart';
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
                style: TextStyle(color: Color(0xFF1E73BE), fontSize: 35, fontWeight: FontWeight.w900),
              ),
              Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 3,
                        blurRadius: 4,
                        offset: Offset(0, 2), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.done,
                    color: Color(0xFF1E73BE),
                    size: 30,
                  ))
            ],
          ),
          RoundedButton(text: 'DISPATCH', buttonColor: AppColors.red['dark']!, onPressed: (){})
        ],
      ),
    );
  }
}
