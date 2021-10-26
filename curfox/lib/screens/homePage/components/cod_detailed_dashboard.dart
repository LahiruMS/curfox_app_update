import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CodDetailedDashboardWidget extends StatefulWidget {
  final String depositTitle;
  final String depositAmount;
  final String handTitle;
  final String handAmount;


  const CodDetailedDashboardWidget(
      {required this.depositTitle, required this.depositAmount, required this.handTitle, required this.handAmount});

  @override
  _CodDetailedDashboardWidgetState createState() => _CodDetailedDashboardWidgetState();
}

class _CodDetailedDashboardWidgetState extends State<CodDetailedDashboardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 110,
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
      
          Row(
            
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                  Text(
                widget.depositTitle,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                widget.depositAmount,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w800),
              ),
              
            
            ],
          ),
          SizedBox(height: 10,),
           Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.handTitle,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                widget.handAmount,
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
        borderRadius: BorderRadius.all(Radius.circular(25)),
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
