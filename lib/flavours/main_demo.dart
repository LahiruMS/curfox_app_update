import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Curfox Demo",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'demo', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'DEMO');
  runApp(configuredApp);
}
