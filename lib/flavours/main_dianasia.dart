import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Dian Asia",
    appLogo: "dianasia_logo",
    child: MyApp(),
  );

  mainCommon(apiUrl: ApiConfig.baseUrlDianasia, tenantPrefix: 'DIANASIA');
  runApp(configuredApp);
}
