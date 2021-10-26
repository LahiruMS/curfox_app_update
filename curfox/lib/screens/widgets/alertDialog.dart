import 'package:flutter/material.dart';
import 'package:cool_alert/cool_alert.dart';

Future showCoolAlert(BuildContext context, bool success, String alertMessage) async {
  await CoolAlert.show(
    context: context,
    text: alertMessage,
    title: "",
    autoCloseDuration: Duration(milliseconds: success ? 1900 : 1800),
    backgroundColor: Colors.transparent,
    lottieAsset: "assets/animations/${success ? "success" : "error"}.json",
    iconHeight: success ? 140 : 120,
    loopAnimation: false,
    type: CoolAlertType.success,
  );
}

Future showCoolAlertComingSoon(BuildContext context) async {
  await CoolAlert.show(
    context: context,
    text: "Launching Soon",
    title: "",
    autoCloseDuration: Duration(milliseconds: 2500),
    backgroundColor: Colors.transparent,
    lottieAsset: "assets/animations/rocket.json",
    iconHeight: 120,
    loopAnimation: false,
    type: CoolAlertType.custom,
  );
}
