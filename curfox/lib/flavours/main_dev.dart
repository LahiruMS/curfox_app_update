import 'package:curfox/helpers/appConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  String appName = "Curfox";
  Widget configuredApp = AppConfig(
    appDisplayName: appName,
    appLogo: "curfox_logo",
    appInternalId: 1,
    child: MyApp(),
  );

  mainCommon(appName);
  runApp(configuredApp);
}
