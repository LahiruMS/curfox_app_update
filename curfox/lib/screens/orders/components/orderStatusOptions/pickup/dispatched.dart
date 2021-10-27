import 'package:flutter/material.dart';

class Dispatched extends StatelessWidget {
  const Dispatched({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(
            "DISPATCHED",
            style: TextStyle(color: Colors.red, fontSize: 30, fontWeight: FontWeight.w900),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "TO THE WAREHOUSE",
            style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
