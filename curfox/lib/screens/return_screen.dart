import 'dart:ui';

import 'package:curfox/screens/delivery_detailed_screen.dart';
import 'package:flutter/material.dart';

class ReturnScreen extends StatefulWidget {
  const ReturnScreen({Key? key}) : super(key: key);

  @override
  _ReturnScreenState createState() => _ReturnScreenState();
}

class _ReturnScreenState extends State<ReturnScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Container(
            width: 350,
            margin: EdgeInsets.symmetric(horizontal: 15, vertical: 30),
            padding: EdgeInsets.symmetric(vertical: 60, horizontal: 30),
            child: Column(
              children: [
                Text(
                  "Reason",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      fontWeight: FontWeight.w800),
                ),
                SizedBox(
                  height: 40,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 1),
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 3,
                        blurRadius: 5,
                        offset: Offset(0, 2), // changes position of shadow
                      ),
                    ],
                  ),
                  child: DropdownButton<String>(
                    items: <String>['A', 'B', 'C', 'D'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: new Text(value),
                      );
                    }).toList(),
                    onChanged: (_) {},
                    hint: Text("Select item  "),
                    disabledHint: Text("Disabled"),
                    elevation: 8,
                    style: TextStyle(color: Colors.black, fontSize: 20),
                    icon: Icon(Icons.arrow_drop_down_circle),
                  ),
                ),
                SizedBox(height: 50),
                ElevatedButton(
                    onPressed: () => customDialog(context),
                    child: Text("SUBMIT"),
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.red,
                        primary: Colors.white,
                        minimumSize: Size(88, 36),
                        padding: EdgeInsets.symmetric(
                            horizontal: 75.0, vertical: 15),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15.0)),
                        )))
              ],
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(25)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
          ),
          Image.asset(
            "assets/riderimg.jpg",
            height: 290,
          )
        ],
      ),
    );
  }

  Future<void>? customDialog(context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0)),
              child: Container(
                height: 200,
                padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                       Text(
                        "Are you sure? ",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 25,
                            fontWeight: FontWeight.w800),
                      ),
                      SizedBox(height: 50,),
                      Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                        ElevatedButton(
                              onPressed: () =>  
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (_) {
                                  return DeliveryDetailedScreen();
                                })),
                              child: Text("Confirm"),
                              style: TextButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  primary: Colors.white,
                                  minimumSize: Size(88, 36),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 35.0, vertical: 15),
                                  shape: const RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(15.0)),
                                  ))),
                                   ElevatedButton(
                              onPressed: () => Navigator.of(context).pop(),
                               
                              child: Text("Cancel"),
                              style: TextButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  primary: Colors.white,
                                  minimumSize: Size(88, 36),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 35.0, vertical: 15),
                                  shape: const RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(15.0)),
                                  )))
                     ], 
                    )],
                  ),
                  width: 400.0,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(10.0))),
            ),
          );
        });
  }
}
