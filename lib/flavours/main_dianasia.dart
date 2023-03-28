import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Dian Asia",
    appLogo: "dianasia_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'dianasia', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'DIANASIA');
  runApp(configuredApp);
}
