import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Redbox",
    appLogo: "redbox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'redbox', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'REDBOX');
  runApp(configuredApp);
}
