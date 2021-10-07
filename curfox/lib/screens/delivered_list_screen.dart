import 'package:curfox/screens/deliveryform.dart';
import 'package:curfox/screens/profile.dart';
import 'package:curfox/widgets/pickup_order/tabs/deliverd_orders_tab.dart';
import 'package:flutter/material.dart';


class DeliverdListScreen extends StatefulWidget {
  const DeliverdListScreen({ Key? key }) : super(key: key);

  @override
  _DeliverdListScreenState createState() => _DeliverdListScreenState();
}

class _DeliverdListScreenState extends State<DeliverdListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: new Center(child: new Text('Delivered Orders', textAlign: TextAlign.center)),
        backgroundColor: Color(0xFF1E73BE),
        shape: ContinuousRectangleBorder(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(50.0),
            bottomRight: Radius.circular(50.0),
          ),
        ),
        toolbarHeight: 90.0,
        leading: GestureDetector(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => Profile()));
          },
          child: Icon(
            Icons.account_circle_rounded,
            size: 40,
          ),
        ),
        actions: <Widget>[
          Padding(
              padding: EdgeInsets.only(right: 5.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => DeliveryForm()));
                },
                child: Icon(
                  Icons.menu_rounded,
                  size: 40,
                ),
              )),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top:25.0),
          child: DeliveredOrdersTab(),
        ),
      ),
      
    );
  }
}