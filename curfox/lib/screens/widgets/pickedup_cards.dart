import 'package:flutter/material.dart';

class PickedupCardWidget extends StatefulWidget {
  final String title;
  final String amount;


  const PickedupCardWidget({
    required this.title,
    required this.amount,
  });

  @override
  _PickedupCardWidgetState createState() => _PickedupCardWidgetState();
}

class _PickedupCardWidgetState extends State<PickedupCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width/2.3,
      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 20),
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          Text(
            widget.amount,
            style: TextStyle(
                color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800),
          ),
       
        ],
      ),
      alignment: Alignment.center,
      //transform: Matrix4.rotationZ(0.3),
      decoration: BoxDecoration(
        color:  Color(0xFF1E73BE),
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
