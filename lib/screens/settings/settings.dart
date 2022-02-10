import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/customCard.dart';
import 'package:curfox/screens/widgets/rearButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:page_transition/page_transition.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  dynamic progress;
  Map<String, dynamic> appSettings = {};

  @override
  void initState() {
    super.initState();
    appSettings = Map.from(StateHelpers.appSettings);
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.leftToRight, duration: Duration(milliseconds: 250), curve: Curves.ease, child: HomePage()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: ProgressHUD(
        child: Builder(
          builder: (context) {
            progress = ProgressHUD.of(context);
            return Scaffold(
              appBar: customAppbar(context, title: 'Settings', onBackPressed: _onBackPressed, showHomeIcon: false),
              body: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white,
                      AppColors.blue['bgGradient']!,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          CustomCard(
                            padding: EdgeInsets.fromLTRB(30, 20, 15, 10),
                            child: Row(
                              children: [
                                Text(
                                  'Vibration',
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 18),
                                ),
                                Spacer(),
                                Switch(
                                  onChanged: (value) {
                                    setState(() {
                                      appSettings['vibration'] = value;
                                    });
                                  },
                                  value: appSettings['vibration'] ?? true,
                                  activeColor: AppColors.primary,
                                  activeTrackColor: AppColors.primary.withOpacity(0.7),
                                  inactiveThumbColor: AppColors.gray['darker']!.withOpacity(0.8),
                                  inactiveTrackColor: AppColors.gray['dark']!.withOpacity(0.7),
                                )
                              ],
                            ),
                          ),
                          CustomCard(
                            padding: EdgeInsets.fromLTRB(30, 20, 15, 10),
                            child: Row(
                              children: [
                                Text(
                                  'Notifications',
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 18),
                                ),
                                Spacer(),
                                Switch(
                                  onChanged: (value) {
                                    setState(() {
                                      appSettings['notifications'] = value;
                                    });
                                  },
                                  value: appSettings['notifications'] ?? true,
                                  activeColor: AppColors.primary,
                                  activeTrackColor: AppColors.primary.withOpacity(0.7),
                                  inactiveThumbColor: AppColors.gray['darker']!.withOpacity(0.8),
                                  inactiveTrackColor: AppColors.gray['dark']!.withOpacity(0.7),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    RearButton(
                        text: "Update",
                        color: AppColors.primary,
                        onPressed: () async {
                          StateHelpers.appSettings = appSettings;
                          await CacheService.savePref('appSettings', jsonEncode(appSettings));
                          await showCoolAlert(context, true, "Settings updated successfully");
                        })
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
