import 'package:curfox/screens/homepage.dart';
import 'package:curfox/widgets/mainbody.dart';
import 'package:flutter/material.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: new Center(child: new Text('HOME', textAlign: TextAlign.center)),
        backgroundColor: Color(0xFF1E73BE),
        shape: ContinuousRectangleBorder(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(60.0),
            bottomRight: Radius.circular(60.0),
          ),
        ),
        toolbarHeight: 90.0,
        title: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Text("PICKUP RIDER"),
        ),
        leading: GestureDetector(
          onTap: () {
            print("object");
           
          },
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Icon(
              Icons.account_circle_rounded,
              size: 45,
            ),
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
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Icon(
                    Icons.home,
                    size: 35,
                  ),
                ),
              )),
        ],
      ),
      body: Delivery(),
    );
  }
}
