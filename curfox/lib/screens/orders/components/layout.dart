import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'orderAppBar.dart';

class OrderDetailLayout extends StatefulWidget {
  const OrderDetailLayout({Key? key, required this.child, this.imgFromTop = 360, this.appBarTitle = ""}) : super(key: key);
  final Widget child;
  final String appBarTitle;
  final double imgFromTop;

  @override
  _OrderDetailLayoutState createState() => _OrderDetailLayoutState();
}

class _OrderDetailLayoutState extends State<OrderDetailLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OrderAppBar(
        title: widget.appBarTitle,
      ),
      body: ListView(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                margin: EdgeInsets.fromLTRB(0, widget.imgFromTop, 40, 40),
                width: MediaQuery.of(context).size.width * 0.9,
                height: MediaQuery.of(context).size.width * 0.9,
                child: Lottie.asset(
                  'assets/animations/rider.json',
                ),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.fromLTRB(20, 20, 20, 0),
                padding: EdgeInsets.all(30),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 12,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: widget.child,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
