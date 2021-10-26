
import 'package:curfox/screens/homescreen/homePage.dart';
import 'package:flutter/material.dart';



class DeliveryDetails extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: new Center(child: new Text('HOME', textAlign: TextAlign.center)),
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
                context, MaterialPageRoute(builder: (_) => HomePage()));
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
                onTap: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => HomePage()));
                },
                child: Icon(
                  Icons.home_filled,
                  size: 40,
                ),
              )),
        ],
      ),
      body: Column(
        children :[
      
      Padding(
        padding:
            const EdgeInsets.only(left: 50.0, right: 50.0, top: 100, bottom: 0),
        child: TextField(
          obscureText: false,
          decoration: InputDecoration(
              enabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(30.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(30.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              hintText: 'Reciver Name'),
        ),
      ),
 SizedBox(
              height: 40,
            ),
       Padding(
        padding:
            const EdgeInsets.only(left: 50.0, right: 50.0, top: 100, bottom: 0),
        child: TextField(
          obscureText: false,
          decoration: InputDecoration(
              enabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(30.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(30.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              hintText: 'Reciver ID'),
        ),
      ),])
    );
  }
}