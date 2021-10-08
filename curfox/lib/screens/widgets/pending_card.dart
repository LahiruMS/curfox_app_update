import 'package:flutter/material.dart';

class PendingCardWidget extends StatefulWidget {
  final String title;
  final String amount;
  final String types;

  const PendingCardWidget({
    required this.title,
    required this.amount,
    required this.types,
  });

  @override
  _PendingCardWidgetState createState() => _PendingCardWidgetState();
}

class _PendingCardWidgetState extends State<PendingCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width/2.3,
      margin: EdgeInsets.symmetric(horizontal: 6, vertical: 20),
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              widget.title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
          Text(
            widget.amount,
            style: TextStyle(
                color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              widget.types,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
      alignment: Alignment.center,
      //transform: Matrix4.rotationZ(0.3),
      decoration: BoxDecoration(
        color: Colors.black45,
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
