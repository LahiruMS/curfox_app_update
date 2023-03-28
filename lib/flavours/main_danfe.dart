import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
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
