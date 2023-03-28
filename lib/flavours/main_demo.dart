import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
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
