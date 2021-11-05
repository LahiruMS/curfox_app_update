import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Blue Wagon",
    appLogo: "blueWagon_logo",
    child: MyApp(),
  );

  mainCommon(apiUrl: ApiConstants.baseUrlBlueWagon);
  runApp(configuredApp);
}
