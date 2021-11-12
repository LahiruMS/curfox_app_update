import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConstants.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Jhatta",
    appLogo: "jhatta_logo",
    child: MyApp(),
  );

  mainCommon(apiUrl: ApiConstants.baseUrlJhatta);
  runApp(configuredApp);
}
