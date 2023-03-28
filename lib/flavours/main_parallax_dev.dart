import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Parallax Dev",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'parallax', apiUrl: ApiConfig.baseUrlDev, envTenantPrefix: 'PARALLAX_DEV');
  runApp(configuredApp);
}
