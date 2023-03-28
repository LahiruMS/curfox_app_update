import 'package:flutter/material.dart';
import '../helpers/appConfig.dart';
import '../infrastructure/services/apiConfig.dart';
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
