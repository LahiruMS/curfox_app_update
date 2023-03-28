import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Demo Dev",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'demo', apiUrl: ApiConfig.baseUrlDev, envTenantPrefix: 'DEMO_DEV');
  runApp(configuredApp);
}
