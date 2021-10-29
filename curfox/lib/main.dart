import 'dart:convert';
import 'dart:io';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/services/authService.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/login/login.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'helpers/appHttpOverrides.dart';
import 'helpers/cacheService.dart';

void main() {
  HttpOverrides.global = new AppHttpOverrides();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Future<bool> checkLoginStatus() async {
    bool status = await CacheService.getLoggedInStatus();
    if (status == true) {
    } else {
      status = false;
    }
    return status;
  }

  loginProcedure(BuildContext context) async {
    String? userData = await CacheService.getUserData();
    String email = jsonDecode(userData!)['email'];
    String? password = await CacheService.getUserPassword();
    String? authenticationMessage = await AuthService.login(email, password);
    if (authenticationMessage == "Success") {
      Navigator.pushReplacement(context, new MaterialPageRoute(builder: (context) => HomePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Curfox',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: AppColors.primary,

      ),
      home: FutureBuilder<bool>(
        future: checkLoginStatus(),
        builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
          if (snapshot.hasData) {
            if (snapshot.data == true) {
              loginProcedure(context);
              return LoadingIndicator();
            } else {
              return Login();
            }
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return LoadingIndicator();
          } else {
            return LoadingIndicator();
          }
        },
      ),
    );
  }
}
