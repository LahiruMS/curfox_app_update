import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "RedMail",
    appLogo: "redmail_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'redmail', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'REDMAIL');
  runApp(configuredApp);
}
