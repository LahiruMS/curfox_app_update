import 'dart:convert';

import 'package:curfox/screens/homepage.dart';
import 'package:curfox/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';


class Profile extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Map<String, dynamic> userDataMap = {};

  @override
  void initState() {
    super.initState();
    getProfileData();
  }

  getProfileData() async {
    final storage = new FlutterSecureStorage();
    String? jdktoken = await storage.read(key: 'token');

    String? userData = await storage.read(key: 'user');

    setState(() {
      userDataMap = jsonDecode(userData!);
    });

    print("wwdwdwdwdw");

    print("feffeedf $jdktoken");

    print("feeffew $userDataMap");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 30,
            )),
        title: new Center(
            child: new Text('PROFILE',
                style: TextStyle(color: Colors.black),
                textAlign: TextAlign.center)),
        backgroundColor: Colors.white,
        shape: ContinuousRectangleBorder(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(50.0),
            bottomRight: Radius.circular(50.0),
          ),
        ),
        toolbarHeight: 90.0,
        actions: <Widget>[
          Padding(
              padding: EdgeInsets.only(right: 30.0),
              child: IconButton(
                onPressed: () =>
                    Navigator.push(context, MaterialPageRoute(builder: (_) {
                  return HomePage();
                })),
                icon: Icon(
                  Icons.home,
                  size: 40,
                  color: Colors.black,
                ),
              )),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 23,
            ),
            Icon(
              Icons.account_circle_rounded,
              size: 80,
              color: Colors.black87,
            ),
            //name profile
            Text(
              userDataMap['first_name'] ?? '',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
            ),
            Container(
              width: 100,
              height: 10,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              padding: EdgeInsets.all(30),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Color(0xFF1E73BE),
                borderRadius: BorderRadius.all(Radius.circular(200)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 45,
            ),
            dataView(
              "Name",
              "${userDataMap['first_name'] ?? ''} ${userDataMap['last_name'] ?? ''} ",
            ),
         
            dataView(
              "NIC",
              userDataMap['nic'] ?? '',
            ),
            
            dataView("Mobile", "${userDataMap['phone'] ?? ''}"),
         
           
            SizedBox(
              height: 10,
            ),
            GestureDetector(
              onTap: () =>
                  Navigator.push(context, MaterialPageRoute(builder: (_) {
                final storage = new FlutterSecureStorage();
                storage.deleteAll();
      
                return Login();
              })),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.logout,
                    size: 30,
                  ),
                  SizedBox(
                    height: 60,
                    width: 20,
                  ),
                  Text(
                    "Logout",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Row dataView(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          
          width: MediaQuery.of(context).size.width/4,
          height: MediaQuery.of(context).size.width/8,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          padding: EdgeInsets.all(1),
          child: Text(
            title,
            style: TextStyle(
                color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800),
          ),
          alignment: Alignment.center,
          //transform: Matrix4.rotationZ(0.3),
          decoration: BoxDecoration(
            color: Color(0xFF1E73BE),
            borderRadius: BorderRadius.all(Radius.circular(130)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 3,
                blurRadius: 7,
                offset: Offset(0, 2), // changes position of shadow
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.all(18),
          margin: EdgeInsets.only(bottom: 10),
          child: Text(
            value,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
