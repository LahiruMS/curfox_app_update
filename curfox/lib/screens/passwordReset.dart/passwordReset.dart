import 'dart:convert';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PasswordResetScreen extends StatefulWidget {
  const PasswordResetScreen({Key? key}) : super(key: key);

  @override
  _PasswordResetScreenState createState() => _PasswordResetScreenState();
}

class _PasswordResetScreenState extends State<PasswordResetScreen> {
  final _formKey = GlobalKey<FormState>();
  late bool _passwordVisibleOld = false;
  late bool _passwordVisible = false;
  late bool _passwordVisibleConfirm = false;

  late String passwordOld, password, passwordConfirm;
  bool isLoading = false;

  TextEditingController _passwordControllerOld = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();
  TextEditingController _passwordControllerConfirm =
      new TextEditingController();
  GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  late ScaffoldMessengerState scaffoldMessenger;

  @override
  void initState() {
    _passwordVisibleOld = false;
    _passwordVisible = false;
    _passwordVisibleConfirm = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reset Password"),
      ),
      body: SingleChildScrollView(
          child: Column(children: <Widget>[
        //old passwrord
        Padding(
          padding: const EdgeInsets.only(
              left: 50.0, right: 50.0, top: 70, bottom: 0),
          child: TextField(
            controller: _passwordControllerOld,
            onSubmitted: (val) {
              passwordOld = val;
            },
            obscureText: !_passwordVisibleOld,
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
                suffixIcon: IconButton(
                  icon: Icon(
                    // Based on passwordVisible state choose the icon
                    _passwordVisibleOld ? Icons.visibility : Icons.visibility_off,
                    color: Theme.of(context).primaryColorDark,
                  ),
                  onPressed: () {
                    // Update the state i.e. toogle the state of passwordVisible variable
                    setState(() {
                      _passwordVisibleOld = !_passwordVisibleOld;
                    });
                  },
                ),
                labelText: 'Password',
                hintText: 'Enter correct password'),
          ),
        ),

        //password
        Padding(
          padding: const EdgeInsets.only(
              left: 50.0, right: 50.0, top: 30, bottom: 0),
          //password
          child: TextField(
            controller: _passwordController,
            onSubmitted: (val) {
              password = val;
            },
            obscureText: !_passwordVisible,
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
                suffixIcon: IconButton(
                  icon: Icon(
                    // Based on passwordVisible state choose the icon
                    _passwordVisible ? Icons.visibility : Icons.visibility_off,
                    color: Theme.of(context).primaryColorDark,
                  ),
                  onPressed: () {
                    // Update the state i.e. toogle the state of passwordVisible variable
                    setState(() {
                      _passwordVisible = !_passwordVisible;
                    });
                  },
                ),
                labelText: 'Password',
                hintText: 'Enter correct password'),
          ),
        ),

        //password confirmation

        Padding(
          padding: const EdgeInsets.only(
              left: 50.0, right: 50.0, top: 30, bottom: 0),
          child: TextField(
            controller: _passwordControllerConfirm,
            onSubmitted: (val) {
              passwordConfirm = val;
            },
            obscureText: _passwordVisibleConfirm,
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
                suffixIcon: IconButton(
                  icon: Icon(
                    // Based on passwordVisible state choose the icon
                    _passwordVisibleConfirm ? Icons.visibility : Icons.visibility_off,
                    color: Theme.of(context).primaryColorDark,
                  ),
                  onPressed: () {
                    // Update the state i.e. toogle the state of passwordVisible variable
                    setState(() {
                      _passwordVisibleConfirm = !_passwordVisibleConfirm;
                    });
                  },
                ),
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
                if (_passwordControllerOld.text.isEmpty ||
                    _passwordController.text.isEmpty ||
                    _passwordControllerConfirm.text.isEmpty) {
                  scaffoldMessenger.showSnackBar(
                      SnackBar(content: Text("Please Fill all fileds")));
                  return;
                }
                reset_password(_passwordControllerOld.text,
                    _passwordController.text, _passwordControllerConfirm.text);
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
      ])),
    );
  }

  reset_password(password_old, password_current, password_confirm) async {
    password_old = "admin@curfox.com";
    password = "@parallax<>";

    String responseMessage = "Something went wrong, Please try again!";

    Map data = {
      'old_password': password_old,
      'password': password_current,
      'password_confirmation': password_confirm
    };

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
}
