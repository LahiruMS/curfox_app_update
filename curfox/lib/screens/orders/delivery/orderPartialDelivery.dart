import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/components/layout.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class OrderPartialDelivery extends StatefulWidget {
  const OrderPartialDelivery({Key? key}) : super(key: key);

  @override
  _OrderPartialDeliveryState createState() => _OrderPartialDeliveryState();
}

class _OrderPartialDeliveryState extends State<OrderPartialDelivery> {
  TextEditingController _codController = new TextEditingController();
  dynamic selectedReason = null;

  @override
  void dispose() {
    _codController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OrderDetailLayout(
      appBarTitle: "PARTIAL DELIVERY",
      imgFromTop: 380,
      child: Container(
        height: 380,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "COD(Rs.)",
              style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w800),
            ),
            SizedBox(
              height: 30,
            ),
            Container(
              width: MediaQuery.of(context).size.width*0.65,
              child: TextField(
                controller: _codController,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.fromLTRB(25, 10, 25, 10),
                  enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: const BorderSide(
                      color: Colors.black,
                    ),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: const BorderSide(
                      color: Colors.black,
                    ),
                  ),
                  hintStyle: TextStyle(color: Colors.black.withOpacity(0.67), fontSize: 19),
                  hintText: 'Enter value',
                ),
                style: TextStyle(color: Colors.black.withOpacity(0.85), fontSize: 19),
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Reason",
              style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w800),
            ),
            SizedBox(
              height: 30,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30),
              width: MediaQuery.of(context).size.width*0.65,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(width: 1),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  items: <String>['A', 'B', 'C', 'D'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: new Text(value),
                    );
                  }).toList(),
                  value: selectedReason,
                  onChanged: (value) {
                    setState(() {
                      selectedReason=value!;
                    });
                  },
                  hint: Text("Select item"),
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
              buttonColor: AppColors.orange['light']!,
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
