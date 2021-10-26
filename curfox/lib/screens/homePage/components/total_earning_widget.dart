import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class TotalEarningCardWidget extends StatefulWidget {
  final String title;
  final String amount;
  final String currency;

  const TotalEarningCardWidget({
    required this.title,
    required this.amount,
    required this.currency
  });

  @override
  _TotalEarningCardWidgetState createState() => _TotalEarningCardWidgetState();
}

class _TotalEarningCardWidgetState extends State<TotalEarningCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 130,
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      padding: EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.title,
            style: TextStyle(
                color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.amount,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontWeight: FontWeight.w800),
              ),
              SizedBox(width: 10,),
              Text(
                widget.currency,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ],
      ),
      alignment: Alignment.center,
      //transform: Matrix4.rotationZ(0.3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(15)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 3,
            blurRadius: 4,
            offset: Offset(0, 2), // changes position of shadow
          ),
        ],
      ),
    );
  }
}
