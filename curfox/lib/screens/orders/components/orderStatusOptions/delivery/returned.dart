import 'package:flutter/material.dart';

class Returned extends StatelessWidget {
  const Returned({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "RETURNED",
            style: TextStyle(color: Color(0xFFBD3C3C), fontSize: 35, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
