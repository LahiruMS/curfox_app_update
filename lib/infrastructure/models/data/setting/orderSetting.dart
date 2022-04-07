class OrderSetting {
  final WaybillSetting waybillSetting;
  final bool originCityFreeze;
  final bool sameDayReschedule;
  final bool truckDriverEnabled;
  final String? truckDriverRole;

  OrderSetting({required this.waybillSetting, required this.originCityFreeze, required this.sameDayReschedule, required this.truckDriverEnabled, required this.truckDriverRole});

  factory OrderSetting.fromJson(Map<String, dynamic> json) {
    return OrderSetting(
      waybillSetting: WaybillSetting.fromJson(json['waybill_setting']),
      originCityFreeze: json['origin_city_freeze'],
      sameDayReschedule: json['same_day_reschedule'],
      truckDriverEnabled: json['truck_driver_enabled'],
      truckDriverRole: json['truck_driver_role'],
    );
  }
}

class WaybillSetting {
  final String autoWaybillPrefix;
  final String manualWaybillPrefix;
  final String digitCount;
  final bool suffixEnabled;
  final String autoWaybillSuffix;
  final String manualWaybillSuffix;

  WaybillSetting(
      {required this.autoWaybillPrefix, required this.manualWaybillPrefix, required this.digitCount, required this.suffixEnabled, required this.autoWaybillSuffix, required this.manualWaybillSuffix});

  factory WaybillSetting.fromJson(Map<String, dynamic> json) {
    return WaybillSetting(
      autoWaybillPrefix: json['auto_waybill_prefix'],
      manualWaybillPrefix: json['manual_waybill_prefix'],
      digitCount: json['digit_count'],
      suffixEnabled: json['suffix_enabled'],
      autoWaybillSuffix: json['auto_waybill_suffix'],
      manualWaybillSuffix: json['manual_waybill_suffix'],
    );
  }
}
