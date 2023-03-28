import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Azooz Express",
    appLogo: "azoozexpress_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'azoozexpress', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'AZOOZEXPRESS');
  runApp(configuredApp);
}
