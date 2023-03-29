import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Jhatta",
    appLogo: "jhatta_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'jhatta', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'JHATTA');
  runApp(configuredApp);
}
