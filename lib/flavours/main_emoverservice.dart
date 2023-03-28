import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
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
