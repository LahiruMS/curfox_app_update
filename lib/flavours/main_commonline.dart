import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Commonline Express",
    appLogo: "commonline_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'commonline', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'COMMONLINE');
  runApp(configuredApp);
}
