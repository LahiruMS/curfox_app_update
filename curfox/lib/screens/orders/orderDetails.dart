import 'dart:async';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/order.dart';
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
  const OrderDetail({Key? key, required this.orderID}) : super(key: key);
  final String orderID;

  @override
  _OrderDetailState createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();
  late Future<Order> orderFuture;

  @override
  void initState() {
    super.initState();
    _refresh();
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
    } else if (key == Constants.orderKeys['delivered'] || key == Constants.orderKeys['delivered-pickup']) {
      return Delivered();
    } else if (key == Constants.orderKeys['partiallyDelivered']) {
      return PartialDelivery();
    } else {
      return Container();
    }
  }

  Future<Null> _refresh() async {
    orderFuture = OrderService.fetchOrderByID(widget.orderID);
    setState(() {});
    return null;
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: OrderList()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: FutureBuilder<Order>(
        future: orderFuture,
        builder: (BuildContext context, AsyncSnapshot<Order> snapshot) {
          if (snapshot.hasData) {
            String key = snapshot.data!.status.key;
            key = "key_14";
            return OrderDetailLayout(
              imgFromTop: key == Constants.orderKeys['deliveryPending'] ? 450 : 360,
              child: Container(
                height: key == Constants.orderKeys['deliveryPending'] ? 450 : 360,
                child: RefreshIndicator(
                  key: _refreshIndicatorKey,
                  onRefresh: _refresh,
                  child: Center(
                    child: NotificationListener<OverscrollIndicatorNotification>(
                      onNotification: (overscroll) {
                        overscroll.disallowGlow();
                        return false;
                      },
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          CustomerInformation(order: snapshot.data),
                          buildButtons(key),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          } else {
            return OrderDetailLayout(
              child: Container(
                height: 360,
                child: LoadingIndicator(),
              ),
            );
          }
        },
      ),
    );
  }
}
