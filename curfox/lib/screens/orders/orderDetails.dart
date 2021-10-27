import 'dart:async';
import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/components/customerInformation.dart';
import 'package:curfox/screens/orders/components/layout.dart';
import 'package:curfox/screens/orders/components/orderStatusOptions/delivery/delivered.dart';
import 'package:curfox/screens/orders/components/orderStatusOptions/delivery/deliveryPending.dart';
import 'package:curfox/screens/orders/components/orderStatusOptions/delivery/partialDelivery.dart';
import 'package:curfox/screens/orders/components/orderStatusOptions/pickup/confirmPickup.dart';
import 'package:curfox/screens/orders/components/orderStatusOptions/pickup/pickedUp.dart';
import 'package:curfox/screens/orders/components/orderStatusOptions/pickup/dispatched.dart';
import 'package:curfox/screens/orders/orderList.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:page_transition/page_transition.dart';

class OrderDetail extends StatefulWidget {
  const OrderDetail({Key? key, required this.orderID, required this.orderType}) : super(key: key);
  final String orderID;
  final String orderType;

  @override
  _OrderDetailState createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail> {
  late Future<Order> orderFuture;

  @override
  void initState() {
    super.initState();
    orderFuture = OrderService.fetchOrderByID(widget.orderID);
  }

  Widget buildButtons(String key) {
    if (key == Constants.orderKeys['pickupPending']) {
      return ConfirmPickup();
    } else if (key == Constants.orderKeys['pickedUp']) {
      return PickedUp();
    } else if (key == Constants.orderKeys['dispatched']) {
      return Dispatched();
    } else if (key == Constants.orderKeys['deliveryPending']) {
      return DeliveryPending();
    } else if (key == Constants.orderKeys['delivered']) {
      return Delivered();
    } else if (key == Constants.orderKeys['partiallyDelivered']) {
      return PartialDelivery();
    } else {
      return Container();
    }
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: OrderList(orderType: widget.orderType)),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: OrderDetailLayout(
        child: FutureBuilder<Order>(
          future: orderFuture,
          builder: (BuildContext context, AsyncSnapshot<Order> snapshot) {
            if (snapshot.hasData) {
              String key = snapshot.data!.status.key;
              return Container(
                height: MediaQuery.of(context).size.height * 0.5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomerInformation(order: snapshot.data),
                    buildButtons(key),
                  ],
                ),
              );
            } else {
              return Container(height: MediaQuery.of(context).size.height * 0.5, child: LoadingIndicator());
            }
          },
        ),
      ),
    );
  }
}
