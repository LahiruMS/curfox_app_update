import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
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
