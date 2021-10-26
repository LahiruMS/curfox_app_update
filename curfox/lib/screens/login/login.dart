import 'package:curfox/infrastructure/services/authService.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/passwordReset.dart/passwordReset.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class Login extends StatefulWidget {
  @override
  _LoginDemoState createState() => _LoginDemoState();
}

class _LoginDemoState extends State<Login> {
  var progress;
  late String email, password;
  TextEditingController _emailController = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      child: Builder(builder: (context) {
        progress = ProgressHUD.of(context);
        return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: SingleChildScrollView(
                child: Column(children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 30.0),
                    child: Center(
                      child: Container(
                          child: Image.asset('assets/images/curfox_logo.png', width: 300, height: 300, fit: BoxFit.fill)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 50.0, right: 50.0, top: 0.0, bottom: 0),
                    child: TextField(
                      controller: _emailController,
                      onSubmitted: (val) {
                        email = val;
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
                          labelText: 'Email',
                          hintText: 'Enter valid email'),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 50.0, right: 50.0, top: 30, bottom: 0),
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
                      decoration: BoxDecoration(color: Color(0xFF1E73BE), borderRadius: BorderRadius.circular(30)),
                      child: FlatButton(
                        onPressed: () async {
                          if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
                            await showCoolAlert(context, false, 'Please fill all fields');
                          }
                          progress.show();
                          String? authenticationMessage = await AuthService.login(_emailController.text, _passwordController.text);
                          progress.dismiss();
                          if (authenticationMessage == "Success") {
                            Navigator.pushReplacement(context, new MaterialPageRoute(builder: (context) => HomePage()));
                          } else {
                            await showCoolAlert(context, false, authenticationMessage!);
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
                  Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: Container(
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) {
                              return PasswordResetScreen();
                            }));
                          },
                          child: Text(
                            'Forgot Password',
                            style: TextStyle(color: Colors.grey, fontSize: 15),
                          ),
                        ),
                      ))
                ]),
              ),
            ));
      }),
    );
  }
}
