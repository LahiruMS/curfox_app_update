import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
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
