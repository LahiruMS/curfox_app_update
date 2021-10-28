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
      appBarTitle: "RETURN",
      imgFromTop: 280,
      child: Container(
        height: 280,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Reason",
              style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w800),
            ),
            SizedBox(
              height: 40,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30),
              width: MediaQuery.of(context).size.width*0.65,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(width: 1),
                borderRadius: BorderRadius.all(Radius.circular(10)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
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
                  style: TextStyle(color: Colors.black, fontSize: 19),
                  icon: Icon(Icons.arrow_drop_down_circle),
                ),
              ),
            ),
            SizedBox(height: 20),
            RoundedButton(
              text: 'SUBMIT',
              buttonColor: AppColors.primary,
              onPressed: () {
                showConfirmDialog(context, () {});
              },
              horizontalPadding: 50,
            )
          ],
        ),
      ),
    );
  }
}
