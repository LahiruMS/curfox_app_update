import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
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
