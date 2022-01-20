import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Curfox-Demo",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(apiUrl: ApiConfig.baseUrlDemo, tenantPrefix: 'DEMO');
  runApp(configuredApp);
}
