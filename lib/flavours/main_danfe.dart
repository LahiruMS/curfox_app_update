import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Danfe",
    appLogo: "danfe_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'danfe', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'DANFE');
  runApp(configuredApp);
}
