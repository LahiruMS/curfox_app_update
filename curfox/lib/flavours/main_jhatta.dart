import 'package:curfox/helpers/appConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  String appName = "Jhatta";
  Widget configuredApp = AppConfig(
    appDisplayName: appName,
    appLogo: "jhatta_logo",
    appInternalId: 3,
    child: MyApp(),
  );

  mainCommon(appName);
  runApp(configuredApp);
}
