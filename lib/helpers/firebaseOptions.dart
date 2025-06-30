import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions getCurrentPlatform(String tenantPrefix) {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android(tenantPrefix);
      case TargetPlatform.iOS:
        return ios(tenantPrefix);
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
    }

    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static FirebaseOptions android(String tenantPrefix) {
    return FirebaseOptions(
      apiKey: dotenv.env['FIREBASE_CURFOX_API_KEY']!,
      appId: dotenv.env['FIREBASE_${tenantPrefix}_CURFOX_APP_ID']!,
      messagingSenderId: dotenv.env['FIREBASE_CURFOX_FCM_SENDER_ID']!,
      projectId: dotenv.env['FIREBASE_CURFOX_PROJECT_ID']!,
      storageBucket: dotenv.env['FIREBASE_CURFOX_BUCKET']!,
    );
  }

  static FirebaseOptions ios(String tenantPrefix) {
    // Get the bundle ID and client ID based on tenant
    String bundleId = _getIosBundleId(tenantPrefix);
    String clientId = _getIosClientId(tenantPrefix);
    
    return FirebaseOptions(
      apiKey: dotenv.env['FIREBASE_CURFOX_API_KEY']!,
      appId: dotenv.env['FIREBASE_${tenantPrefix}_CURFOX_APP_ID']!,
      messagingSenderId: dotenv.env['FIREBASE_CURFOX_FCM_SENDER_ID']!,
      projectId: dotenv.env['FIREBASE_CURFOX_PROJECT_ID']!,
      storageBucket: dotenv.env['FIREBASE_CURFOX_BUCKET']!,
      iosClientId: clientId,
      iosBundleId: bundleId,
    );
  }
  
  static String _getIosBundleId(String tenantPrefix) {
    switch (tenantPrefix.toUpperCase()) {
      case 'MNG_DEV':
        return 'com.curfox.mng.dev';
      case 'ROYALEXPRESS':
        return 'com.curfox.royalexpress';
      case 'REDBOX':
        return 'com.curfox.redboxtrial';
      case 'LLKEXPRESS':
        return 'com.curfox.llkexpresstrial';
      case 'KLEXPRESS':
        return 'com.curfox.klexpress';
      case 'DEFAULT':
      default:
        return 'com.curfox.curfox';
    }
  }
  
  static String _getIosClientId(String tenantPrefix) {
    // You'll need to get the correct client ID from your Firebase project
    // for each bundle ID. Check your GoogleService-Info.plist files
    switch (tenantPrefix.toUpperCase()) {
      case 'MNG_DEV':
        return dotenv.env['FIREBASE_MNG_DEV_IOS_CLIENT_ID'] ?? 
               '867257560155-2qf101m57t3anp5thggdlth3ie03hole.apps.googleusercontent.com';
      case 'ROYALEXPRESS':
        return dotenv.env['FIREBASE_ROYALEXPRESS_IOS_CLIENT_ID'] ?? 
               '867257560155-2qf101m57t3anp5thggdlth3ie03hole.apps.googleusercontent.com';
      case 'REDBOX':
        return dotenv.env['FIREBASE_REDBOX_IOS_CLIENT_ID'] ?? 
               '867257560155-2qf101m57t3anp5thggdlth3ie03hole.apps.googleusercontent.com';
      case 'LLKEXPRESS':
        return dotenv.env['FIREBASE_LLKEXPRESS_IOS_CLIENT_ID'] ?? 
               '867257560155-2qf101m57t3anp5thggdlth3ie03hole.apps.googleusercontent.com';
      case 'KLEXPRESS':
        return dotenv.env['FIREBASE_KLEXPRESS_IOS_CLIENT_ID'] ?? 
               '867257560155-2qf101m57t3anp5thggdlth3ie03hole.apps.googleusercontent.com';
      case 'DEFAULT':
      default:
        return '867257560155-2qf101m57t3anp5thggdlth3ie03hole.apps.googleusercontent.com';
    }
  }
}