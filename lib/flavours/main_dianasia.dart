import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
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
