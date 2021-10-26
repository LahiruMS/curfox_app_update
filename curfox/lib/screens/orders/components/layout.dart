import 'package:flutter/material.dart';

class OrderDetailLayout extends StatefulWidget {
  const OrderDetailLayout({Key? key, required this.child}) : super(key: key);
  final Widget child;

  @override
  _OrderDetailLayoutState createState() => _OrderDetailLayoutState();
}

class _OrderDetailLayoutState extends State<OrderDetailLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Delivery Details"),
      ),
      body: ListView(
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            padding: EdgeInsets.all(30),
            child: widget.child,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
          ),
          Image.asset(
            "assets/images/riderimg.jpg",
            width: 200,
            height: 300,
          )
        ],
      ),
    );
  }
}
