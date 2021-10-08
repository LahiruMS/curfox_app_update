import 'dart:convert';

import 'package:curfox/colors.dart';
import 'package:curfox/screens/homepage.dart';
import 'package:curfox/screens/password_reset.dart/password_reset_screen.dart';
import 'package:curfox/services/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class Login extends StatefulWidget {
  @override
  _LoginDemoState createState() => _LoginDemoState();
}

class _LoginDemoState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  late String username, password;
  bool isLoading = false;
  TextEditingController _usernameController = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();
  GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  late ScaffoldMessengerState scaffoldMessenger;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    scaffoldMessenger = ScaffoldMessenger.of(context);
    return Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: Center(
                child: Container(
                    // width: 300,
                    // height: 300,
                    child: Image.asset('assets/curfox_logo.png',
                        width: 300, height: 300, fit: BoxFit.fill)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 50.0, right: 50.0, top: 0.0, bottom: 0),
              //usename
              child: TextField(
                controller: _usernameController,
                onSubmitted: (val) {
                  username = val;
                },
                decoration: InputDecoration(
                    enabledBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(17.0)),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                      ),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(17.0)),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(Icons.person),
                    labelText: 'Username',
                    hintText: 'Enter valid username'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 50.0, right: 50.0, top: 30, bottom: 0),
              //password
              child: TextField(
                controller: _passwordController,
                onSubmitted: (val) {
                  password = val;
                },
                obscureText: true,
                decoration: InputDecoration(
                    enabledBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(17.0)),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                      ),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(17.0)),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(Icons.lock),
                    labelText: 'Password',
                    hintText: 'Enter correct password'),
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                    color: Color(0xFF1E73BE),
                    borderRadius: BorderRadius.circular(30)),
                child: FlatButton(
                  onPressed: () {


                    if (isLoading) {
                      return;
                    }
                    if (_usernameController.text.isEmpty ||
                        _passwordController.text.isEmpty) {
                      scaffoldMessenger.showSnackBar(
                          SnackBar(content: Text("Please Fill all fileds")));
                      return;
                    }
                    login(_usernameController.text, _passwordController.text);
                    setState(() {
                      isLoading = true;
                    });
                    if (!isLoading) {
                      Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return
                            // MyTest();
                            HomePage();
                      }));
                    }
                     Navigator.push(context, MaterialPageRoute(builder: (_) {
                      return
                          // MyTest();
                          HomePage();
                    }));
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'OpenSans',
                    ),
                  ),
                ),
              ),
            ),
            Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Container(
                  child: TextButton(
                    onPressed: () {
                         Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return
                          PasswordResetScreen();
                           
                      }));
                    },
                    child: Text(
                      'Forgot Password',
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  ),
                ))
          ]),
        ));
  }

  login(email, password) async {
    email = "admin@curfox.com";
    password = "@parallax<>";
    String responseMessage = "Something went wrong, Please try again!";

    Map data = {'email': email, 'password': password};

    final response = await http.post(Uri.parse(ApiConstants.login),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded"
        },
        body: data,
        encoding: Encoding.getByName("utf-8"));
    setState(() {
      isLoading = false;
    });

    if (response.statusCode == 200) {
      Map<String, dynamic> resposne = jsonDecode(response.body);
      Map<String, dynamic> user = resposne['user'];
      String token = resposne['token'];

      savePref(user, token);
      Navigator.push(context, MaterialPageRoute(builder: (_) {
        return HomePage();
      }));
      responseMessage = resposne['message'];
      print("${resposne['message']}");

      scaffoldMessenger.showSnackBar(SnackBar(
          backgroundColor: AppColors.fail,
          content: Text("${resposne['message']}")));
    } else if (response.statusCode == 401) {
      Map<String, dynamic> resposne = jsonDecode(response.body);
      responseMessage = resposne['message'];
      scaffoldMessenger.showSnackBar(SnackBar(
          backgroundColor: AppColors.fail, content: Text("$responseMessage")));
    } else {
      scaffoldMessenger.showSnackBar(SnackBar(
          backgroundColor: AppColors.fail,
          content: Text("Something went wrong, Please try again!")));
    }
  }

  savePref(Map<String, dynamic> user, String token) async {
    final options = IOSOptions(accessibility: IOSAccessibility.first_unlock);
    // Create storage
    final storage = new FlutterSecureStorage();

// Write value
    var s = json.encode(user);
    await storage.write(key: 'token', value: token);
    await storage.write(key: 'user', value: s);

    // Read value
    String? jdktoken = await storage.read(key: 'token');
    String? userData = await storage.read(key: 'user');
    print("xxxxxxx");
    print("feffef f$jdktoken");
    print("feeffew $userData");
  }
}
