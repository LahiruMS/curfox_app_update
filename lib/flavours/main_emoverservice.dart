import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "E-Mover Service",
    appLogo: "emoverservice_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'emoverservice', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'EMOVERSERVICE');
  runApp(configuredApp);
}
