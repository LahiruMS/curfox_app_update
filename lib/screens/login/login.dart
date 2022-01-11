import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/models/businessSetting.dart';
import 'package:curfox/infrastructure/services/authService.dart';
import 'package:curfox/infrastructure/services/settingService.dart';
import 'package:curfox/screens/homePage/homePage.dart';
//import 'package:curfox/screens/passwordReset.dart/passwordReset.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class Login extends StatefulWidget {
  @override
  _LoginDemoState createState() => _LoginDemoState();
}

class _LoginDemoState extends State<Login> {
  var progress;
  TextEditingController _emailController = new TextEditingController();
  TextEditingController _passwordController = new TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget buildTextField(String label, String hint, IconData icon, TextEditingController controller, bool obscureText) {
    return Padding(
      padding: const EdgeInsets.only(left: 50.0, right: 50.0, top: 0.0, bottom: 0),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(15)),
              borderSide: const BorderSide(
                color: Colors.black54,
              ),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(15)),
              borderSide: const BorderSide(
                color: Colors.black54,
              ),
            ),
            prefixIcon: Icon(icon),
            labelText: label,
            hintText: hint),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var config = AppConfig.of(context);
    return ProgressHUD(
      child: Builder(
        builder: (context) {
          progress = ProgressHUD.of(context);
          return Scaffold(
            backgroundColor: Colors.white,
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
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: 30.0),
                        child: Center(
                          child: Container(child: Image.asset('assets/images/${config!.appLogo}.png', width: 300, height: 300, fit: BoxFit.fill)),
                        ),
                      ),
                      buildTextField('Email', 'Enter valid email', Icons.person, _emailController, false),
                      SizedBox(height: 20),
                      buildTextField('Password', 'Enter correct password', Icons.lock, _passwordController, true),
                      SizedBox(height: 40),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Container(
                          height: 50,
                          width: 200,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                blurRadius: 7,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: TextButton(
                            onPressed: () async {
                              if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
                                await showCoolAlert(context, false, 'Please fill all fields');
                              } else {
                                progress.show();
                                String? authenticationMessage = await AuthService.login(_emailController.text, _passwordController.text);
                                progress.dismiss();
                                if (authenticationMessage == "Success") {
                                  StateHelpers.businessSettings = BusinessSetting.fromJson(await SettingService.fetchBusinessSettingDetails());
                                  Navigator.pushReplacement(context, new MaterialPageRoute(builder: (context) => HomePage()));
                                } else {
                                  await showCoolAlert(context, false, authenticationMessage!);
                                }
                              }
                            },
                            child: Text(
                              'Login',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'OpenSans',
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 60),
                      // Padding(
                      //     padding: const EdgeInsets.only(top: 60),
                      //     child: Container(
                      //       child: TextButton(
                      //         onPressed: () {
                      //           Navigator.push(context, MaterialPageRoute(builder: (_) {
                      //             return PasswordResetScreen();
                      //           }));
                      //         },
                      //         child: Text(
                      //           'Forgot Password',
                      //           style: TextStyle(color: Colors.grey, fontSize: 15),
                      //         ),
                      //       ),
                      //     ))
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
