import 'package:curfox/infrastructure/models/data/businessSetting.dart';

class StateHelpers {
  static String selectedOrderType = "";

  //orderList screen
  static int selectedTabIndex = 0;

  //settings
  static Map<String,dynamic> appSettings = {
    'vibration': true,
    'notifications': true,
  };
  static late BusinessSetting businessSettings;
}
