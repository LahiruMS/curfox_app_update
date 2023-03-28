import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Parallax",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'parallax', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'PARALLAX');
  runApp(configuredApp);
}
