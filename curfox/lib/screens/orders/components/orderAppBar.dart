import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class OrderAppBar extends StatelessWidget implements PreferredSizeWidget {
  const OrderAppBar({Key? key, this.title = "", this.showBackArrow = false}) : super(key: key);
  final String title;
  final bool showBackArrow;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBackArrow,
      backgroundColor: AppColors.primary,
      shape: ContinuousRectangleBorder(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(60.0),
          bottomRight: Radius.circular(60.0),
        ),
      ),
      toolbarHeight: 90.0,
      title: Stack(
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: Text(title != "" ? title : "${StateHelpers.selectedOrderType.split(" ")[0].toUpperCase()}"),
            ),
          ),
          Row(
            children: [
              Spacer(),
              Padding(
                  padding: EdgeInsets.only(right: 5.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: HomePage()),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Icon(
                        Icons.home,
                        size: 35,
                      ),
                    ),
                  )),
            ],
          )
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(90);
}
