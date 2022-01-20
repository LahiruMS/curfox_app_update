import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Redbox",
    appLogo: "redbox_logo",
    child: MyApp(),
  );

  mainCommon(apiUrl: ApiConfig.baseUrlRedbox, tenantPrefix: 'REDBOX');
  runApp(configuredApp);
}
