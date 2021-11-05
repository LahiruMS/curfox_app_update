import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Curfox",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(apiUrl: ApiConstants.baseUrlDev);
  runApp(configuredApp);
}
