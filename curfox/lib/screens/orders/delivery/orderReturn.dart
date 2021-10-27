import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/components/layout.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class OrderReturn extends StatefulWidget {
  const OrderReturn({Key? key}) : super(key: key);

  @override
  _OrderReturnState createState() => _OrderReturnState();
}

class _OrderReturnState extends State<OrderReturn> {
  @override
  Widget build(BuildContext context) {
    return OrderDetailLayout(
      child: Column(
        children: [
          Text(
            "Reason",
            style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w800),
          ),
          SizedBox(
            height: 40,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 30),
            width: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(width: 1),
              borderRadius: BorderRadius.all(Radius.circular(15)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 3,
                  blurRadius: 5,
                  offset: Offset(0, 2), // changes position of shadow
                ),
              ],
            ),
            child: DropdownButton<String>(
              items: <String>['A', 'B', 'C', 'D'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: new Text(value),
                );
              }).toList(),
              onChanged: (_) {},
              hint: Text("Select item  "),
              disabledHint: Text("Disabled"),
              elevation: 8,
              style: TextStyle(color: Colors.black, fontSize: 20),
              icon: Icon(Icons.arrow_drop_down_circle),
            ),
          ),
          SizedBox(height: 50),
          RoundedButton(
            text: 'SUBMIT',
            buttonColor: AppColors.blue['dark']!,
            onPressed: () => {
              showConfirmDialog(context, () => {}),
            },
          )
        ],
      ),
    );
  }
}
