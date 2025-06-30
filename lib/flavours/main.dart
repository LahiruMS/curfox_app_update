import 'dart:convert';
import 'dart:io';
import 'package:curfox/helpers/firebaseOptions.dart';
import 'package:curfox/infrastructure/models/data/setting/orderSetting.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/helpers/appHttpOverrides.dart';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:curfox/infrastructure/models/data/setting/businessSetting.dart';
import 'package:curfox/infrastructure/services/authService.dart';
import 'package:curfox/infrastructure/services/fcmService.dart';
import 'package:curfox/infrastructure/services/settingService.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/login/login.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';


void mainCommon({required String tenant, required String apiUrl, required String envTenantPrefix}) async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = new AppHttpOverrides();
  
  // Set API config IMMEDIATELY
  ApiConfig.baseUrl = apiUrl;
  ApiConfig.tenant = tenant;
  print("✅ API Config set - Base URL: ${ApiConfig.baseUrl}");
  print("✅ API Config set - Tenant: ${ApiConfig.tenant}");
  
  try {
    await dotenv.load(fileName: ".env");
    print("✅ Environment loaded");
    
    // Initialize Firebase - REQUIRED for FCM
    try {
      // Check if Firebase is already initialized
      Firebase.app();
      print("✅ Firebase already initialized");
    } catch (e) {
      // Firebase not initialized yet, so initialize it
      var firebaseOptions = DefaultFirebaseOptions.getCurrentPlatform(envTenantPrefix);
      print("🔥 Initializing Firebase...");
      print("🔥 Firebase App ID: ${firebaseOptions.appId}");
      print("🔥 Firebase Project ID: ${firebaseOptions.projectId}");
      
      // await Firebase.initializeApp(options: firebaseOptions);
      // Before initializing Firebase
if (Firebase.apps.isEmpty) {
  await Firebase.initializeApp();
} else {
  // Firebase is already initialized
  print('🔥 Firebase already initialized');
}
      print("✅ Firebase initialized successfully");
    }
    
    String? appSettings = await CacheService.getAppSettings();
    if (appSettings != null) StateHelpers.appSettings = jsonDecode(appSettings);
    
    // Initialize FCM if notifications are enabled
    if (StateHelpers.appSettings['notifications']) {
      try {
        await FCMService.initialize();
        print("✅ FCM initialized successfully");
      } catch (e) {
        print("❌ FCM initialization failed: $e");
      }
    }
    
  } catch (e) {
    print("❌ Error in mainCommon: $e");
    rethrow; // Re-throw to prevent silent failures
  }
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  Future<bool> checkLoginStatus() async {
    await CacheService.checkFirstRun();
    bool status = await CacheService.getLoggedInStatus();
    if (status != true) {
      status = false;
    }
    return status;
  }

  loginProcedure(BuildContext context) async {
    String? userData = await CacheService.getUserData();
    String email = jsonDecode(userData!)['email'];
    String? password = await CacheService.getUserPassword();
    String? authenticationMessage = await AuthService.login(email, password);
    if (authenticationMessage == "Success") {
      StateHelpers.businessSettings = BusinessSetting.fromJson(await SettingService.fetchBusinessSettingDetails());
      StateHelpers.orderSettings = OrderSetting.fromJson(await SettingService.fetchOrderSetting());
      Navigator.pushReplacement(context, new MaterialPageRoute(builder: (context) => HomePage()));
    } else {
      Navigator.pushReplacement(context, new MaterialPageRoute(builder: (context) => Login()));
    }
  }

  Widget build(BuildContext context) {
    var config = AppConfig.of(context);
    return _buildApp(config!.appDisplayName);
  }

  Widget _buildApp(String appName) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(
        colorScheme: ThemeData().colorScheme.copyWith(
          primary: AppColors.primary,
        ),
      ),
      home: SafeArea(
        child: FutureBuilder<bool>(
          future: checkLoginStatus(),
          builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
            if (snapshot.hasData) {
              if (snapshot.data == true) {
                loginProcedure(context);
                return LoadingIndicator();
              } else {
                return Login();
              }
            } else if (snapshot.hasError) {
              print(snapshot.error);
              return LoadingIndicator();
            } else {
              return LoadingIndicator();
            }
          },
        ),
      ),
    );
  }
}
