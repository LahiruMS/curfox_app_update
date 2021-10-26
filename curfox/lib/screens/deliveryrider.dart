

import 'package:curfox/screens/deliverydetails.dart';
import 'package:curfox/screens/profile/profile.dart';
import 'package:flutter/material.dart';


class DeliveryRider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: new Center(
            child: new Text('DELIVERY RIDER', textAlign: TextAlign.center)),
        backgroundColor: Color(0xFF1E73BE),
        shape: ContinuousRectangleBorder(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(50.0),
            bottomRight: Radius.circular(50.0),
          ),
        ),
        toolbarHeight: 90.0,
        leading: GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => Profile()));
          },
          child: Icon(
            Icons.account_circle_rounded,
            size: 40,
          ),
        ),
        actions: <Widget>[
          Padding(
              padding: EdgeInsets.only(right: 5.0),
              child: GestureDetector(
                onTap: (/* Write listener code here */) {},
                child: Icon(
                  Icons.search,
                  size: 35,
                ),
              )),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Container(
            height: 50,
            width: 200,
            decoration: BoxDecoration(
                color: Color(0xFF1E73BE),
                borderRadius: BorderRadius.circular(30)),
            child: FlatButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => DeliveryDetails()));
              },
              child: Text(
                'Delivery Details',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
