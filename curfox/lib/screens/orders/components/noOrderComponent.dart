import 'package:curfox/helpers/constants.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoOrderComponent extends StatelessWidget {
  const NoOrderComponent({Key? key, required this.orderStatusKey}) : super(key: key);
  final String orderStatusKey;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          width: MediaQuery.of(context).orientation==Orientation.portrait?MediaQuery.of(context).size.width * 0.7:MediaQuery.of(context).size.width * 0.3,
          height: MediaQuery.of(context).orientation==Orientation.portrait?MediaQuery.of(context).size.width * 0.7:MediaQuery.of(context).size.width * 0.3,
          child: Lottie.asset(
            'assets/animations/emptyBox.json',
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20, 30, 20, 30),
          child: Text(
            'You have no ${orderStatusKey != "All" ? Constants.orderStatusRenderMap[orderStatusKey]!['name'].toString().toLowerCase()+" ":""}order items'.toUpperCase(),
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ],
    );
  }
}
