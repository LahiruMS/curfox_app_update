import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Jhatta Dev",
    appLogo: "jhatta_logo",
    child: MyApp(),
  );

  mainCommon(apiUrl: ApiConfig.baseUrlJhattaDev, tenantPrefix: 'JHATTA_DEV');
  runApp(configuredApp);
}
