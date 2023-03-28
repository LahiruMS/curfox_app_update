import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Vegaya",
    appLogo: "vegaya_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'vegaya', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'VEGAYA');
  runApp(configuredApp);
}
