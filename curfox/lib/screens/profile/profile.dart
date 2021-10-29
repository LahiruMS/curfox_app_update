import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/login/login.dart';
import 'package:flutter/material.dart';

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
    String? userData = await CacheService.getUserData();
    setState(() {
      userDataMap = jsonDecode(userData!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Stack(
          children: [
            Positioned.fill(
              child: Align(
                alignment: Alignment.center,
                child: Text("PROFILE"),
              ),
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                Spacer(),
              ],
            )
          ],
        ),
        backgroundColor: AppColors.primary,
        shape: ContinuousRectangleBorder(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(50.0),
            bottomRight: Radius.circular(50.0),
          ),
        ),
        toolbarHeight: MediaQuery.of(context).orientation == Orientation.portrait ? 90 : 70,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              AppColors.blue['bgGradient']!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 50),
                Icon(
                  Icons.account_circle_rounded,
                  size: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.3 : MediaQuery.of(context).size.width * 0.15,
                  color: Colors.black.withOpacity(0.85),
                ),
                SizedBox(height: 10),
                Text(userDataMap['first_name'] ?? '', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                SizedBox(height: 20),
                Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 13,
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  padding: EdgeInsets.all(30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.all(Radius.circular(200)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 45),
                dataView("Name", "${userDataMap['first_name'] ?? ''} ${userDataMap['last_name'] ?? ''} "),
                dataView("Email", userDataMap['email'] ?? ''),
                dataView("Warehouse", "${userDataMap['phone'] ?? ''}"),
                SizedBox(height: 40),
                GestureDetector(
                  onTap: () async {
                    await CacheService.clearPref();
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Login()));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, size: 30),
                      SizedBox(height: 60, width: 20),
                      Text("Logout", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row dataView(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: MediaQuery.of(context).size.width / 2.7,
          height: 50,
          margin: EdgeInsets.fromLTRB(MediaQuery.of(context).size.width * 0.05, 10, 15, 10),
          padding: EdgeInsets.all(1),
          child: Text(
            title,
            style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800),
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.all(Radius.circular(130)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.all(18),
            margin: EdgeInsets.fromLTRB(0, 10, MediaQuery.of(context).size.width * 0.05, 10),
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }
}
