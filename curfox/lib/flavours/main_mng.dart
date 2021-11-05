import 'package:curfox/helpers/appConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  String appName = "MNG";
  Widget configuredApp = AppConfig(
    appDisplayName: appName,
    appLogo: "mng_logo",
    appInternalId: 2,
    child: MyApp(),
  );

  mainCommon(appName);
  runApp(configuredApp);
}
