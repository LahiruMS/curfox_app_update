import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "MNG Dev",
    appLogo: "mng_logo",
    child: MyApp(),
  );

  mainCommon(
      tenant: 'mng', apiUrl: ApiConfig.baseUrlDev, envTenantPrefix: 'MNG_DEV');
  runApp(configuredApp);
}
