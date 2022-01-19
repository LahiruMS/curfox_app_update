import 'package:curfox/infrastructure/models/app/MenuItem.dart';
import 'package:flutter/material.dart';

showImagePickerOptions(BuildContext context) {
  final menuItems = [
    MenuItem(icon: Icons.camera, itemName: "Camera", color: Colors.blue),
    MenuItem(icon: Icons.policy, itemName: "Gallery", color: Colors.blue),
  ];
  showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          topLeft: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context1) {
        return StatefulBuilder(builder: (context2, setState) {
          return Container(
            height: 95.0 * (menuItems.length),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                topLeft: Radius.circular(20),
              ),
              gradient: new LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black45,
                  Colors.black,
                ],
              ),
            ),
            child: ListView(
              children: [
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Container(
                    height: 4,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.lightBlue,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white10,
                          spreadRadius: 3,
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
                  itemBuilder: (context3, index) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 5,
                      ),
                      child: GestureDetector(
                        onTap: () async {},
                        child: ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: menuItems[index].color.shade100,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12.withOpacity(0.05),
                                  spreadRadius: 3,
                                  blurRadius: 2,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            height: 40,
                            width: 40,
                            child: Icon(
                              menuItems[index].icon,
                              size: MediaQuery.of(context).orientation == Orientation.portrait ? MediaQuery.of(context).size.width * 0.06 : MediaQuery.of(context).size.height * 0.065,
                              color: Colors.black,
                            ),
                          ),
                          title: Text(
                            menuItems[index].itemName,
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        });
      });
}
