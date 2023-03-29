import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Zeebo",
    appLogo: "zeebo_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'zeebo', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'ZEEBO');
  runApp(configuredApp);
}
