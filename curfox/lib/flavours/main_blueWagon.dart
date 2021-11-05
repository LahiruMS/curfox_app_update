import 'package:curfox/helpers/appConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  String appName = "Blue Wagon";
  Widget configuredApp = AppConfig(
    appDisplayName: appName,
    appLogo: "blueWagon_logo",
    appInternalId: 4,
    child: MyApp(),
  );

  mainCommon(appName);
  runApp(configuredApp);
}
