import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Commononline Express",
    appLogo: "commononline_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'commononline', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'COMMONONLINE');
  runApp(configuredApp);
}
