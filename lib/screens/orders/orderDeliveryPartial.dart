import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

import 'components/layout.dart';
import 'components/methods/commonFunctions.dart';

class OrderDeliveryPartial extends StatefulWidget {
  const OrderDeliveryPartial({Key? key, required this.waybillNo, required this.refresh}) : super(key: key);
  final String waybillNo;
  final Function refresh;

  @override
  _OrderDeliveryPartialState createState() => _OrderDeliveryPartialState();
}

class _OrderDeliveryPartialState extends State<OrderDeliveryPartial> {
  TextEditingController _codController = new TextEditingController();
  dynamic progress;

  @override
  void dispose() {
    super.dispose();
    _codController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      child: Builder(
        builder: (context) {
          progress = ProgressHUD.of(context);
          return OrderDetailLayout(
            appBarTitle: "PARTIAL DELIVERY",
            imgFromTop: 280,
            onBackPressed: (){
              Navigator.of(context).pop();
            },
            child: Container(
              height: 280,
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
                    width: MediaQuery.of(context).size.width * 0.65,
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
                  RoundedButton(
                    text: 'SUBMIT',
                    buttonColor: AppColors.orange['light']!,
                    onPressed: () {
                      updateOrderStatus(
                        context,
                        [widget.waybillNo],
                        Constants.orderKeys['partiallyDelivered']!,
                        "Order partially delivered",
                        progress,
                        refresh: widget.refresh,
                        otherDetails: {
                          "collected_cod": int.parse(_codController.text),
                          "reason": "test",
                        },
                        onSuccess: () {
                          Navigator.of(context).pop();
                        },
                      );
                    },
                    horizontalPadding: 50,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
