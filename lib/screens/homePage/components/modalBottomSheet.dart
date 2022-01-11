import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/customIcons.dart';
import 'package:curfox/screens/scanner/scanner.dart';
import 'package:curfox/screens/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class MenuItems {
  String itemName;
  IconData icon;
  double iconSize;
  Color? color;
  MenuItems({required this.icon, required this.iconSize, required this.itemName, required this.color});
}

showUtilityOptions(BuildContext context) {
  List<MenuItems> menuItems = [
    MenuItems(icon: CustomIcons.barcode, iconSize: 20, itemName: "Barcode Submit", color: AppColors.gray['darker']),
    MenuItems(icon: CustomIcons.QRCode, iconSize: 26, itemName: "QR Submit", color: AppColors.gray['darker']),
    MenuItems(icon: Icons.app_settings_alt, iconSize: 26, itemName: "Settings", color: AppColors.gray['darker']),
  ];
  showModalBottomSheet(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(20),
        topLeft: Radius.circular(20),
      ),
    ),
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            height: 260,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                topLeft: Radius.circular(20),
              ),
              gradient: new LinearGradient(
                colors: [
                  AppColors.blue['bgGradient']!,
                  AppColors.blue['bgGradient']!,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Container(
                    height: 4,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                ListView.builder(
                  itemCount: menuItems.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 5,
                      ),
                      child: GestureDetector(
                        onTap: () async {
                          Navigator.pushReplacement(
                            context,
                            PageTransition(
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(milliseconds: 250),
                              curve: Curves.ease,
                              child: menuItems[index].itemName == 'Settings' ? Settings() : Scanner(scanType: menuItems[index].itemName),
                            ),
                          );
                        },
                        child: ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: menuItems[index].color,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white10,
                                  spreadRadius: 3,
                                  blurRadius: 2,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            height: 45,
                            width: 45,
                            child: Icon(
                              menuItems[index].icon,
                              size: menuItems[index].iconSize,
                              color: Colors.white,
                            ),
                          ),
                          title: Text(
                            menuItems[index].itemName,
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 10),
              ],
            ),
          );
        },
      );
    },
  );
}
