import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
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
