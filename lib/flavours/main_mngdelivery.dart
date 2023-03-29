import 'package:curfox_app/helpers/appConfig.dart';
import 'package:curfox_app/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "MNG Rider",
    appLogo: "mng_logo",
    child: MyApp(),
  );

  mainCommon(tenant : 'mngdelivery', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'MNG');
  runApp(configuredApp);
}
