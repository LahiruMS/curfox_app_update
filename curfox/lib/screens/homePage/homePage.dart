import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/orderList.dart';
import 'package:curfox/screens/profile/profile.dart';
import 'package:curfox/screens/homePage/components/codDashboard.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/homePage/components/pendingCard.dart';
import 'package:curfox/screens/homePage/components/pickedUpCards.dart';
import 'package:curfox/screens/homePage/components/totalEarning.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffoldKey = new GlobalKey<ScaffoldState>();
  late Future<List<Order>> futureOrders;
  late int totalpickups;

  @override
  void initState() {
    super.initState();
    futureOrders = OrderService.fetchOrders();
  }

  dynamic fetchOrderStats(List<Order>? orderList) {
    int toPickup = 0, toDeliver = 0, pickedUp = 0, delivered = 0;
    orderList!.forEach((order) {
      if (order.status.key == Constants.orderKeys['pickupPending']) {
        toPickup += 1;
      } else if (order.status.key == Constants.orderKeys['deliveryPending']) {
        toDeliver++;
      } else if (order.status.key == Constants.orderKeys['pickedUp']) {
        pickedUp++;
      } else if (order.status.key == Constants.orderKeys['delivered']) {
        delivered++;
      }
    });
    return {
      "toPickup": toPickup,
      "toDeliver": toDeliver,
      "pickedUp": pickedUp,
      "delivered": delivered,
    };
  }

  Future<bool> _onBackPressed() async {
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Stack(
            children: [
              GestureDetector(
                onTap: () {
                  _scaffoldKey.currentState!.openDrawer();
                },
                child: Icon(
                  Icons.account_circle_rounded,
                  size: 40,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Center(
                  child: Text('HOME', textAlign: TextAlign.center),
                ),
              ),
            ],
          ),
          backgroundColor: Color(0xFF1E73BE),
          shape: ContinuousRectangleBorder(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(50.0),
              bottomRight: Radius.circular(50.0),
            ),
          ),
          toolbarHeight: 90.0,
        ),
        drawer: Profile(),
        body: FutureBuilder<List<Order>>(
          future: futureOrders,
          builder: (context, snapshot) {
            try {
              if (snapshot.hasData) {
                dynamic orderStats = fetchOrderStats(snapshot.data);
                return ListView(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList(orderType: 'Pickup')));
                          },
                          child: PendingCardWidget(
                            title: "Pending Pickup",
                            amount: orderStats['toPickup'].toString(),
                            types: "ORDERS",
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList(orderType: 'Delivery')));
                          },
                          child: PendingCardWidget(title: "Pending Delivery", amount: orderStats['toDeliver'].toString(), types: "ORDERS"),
                        ),
                      ],
                    ),
                    TotalEarningCardWidget(
                      title: "Total Earning",
                      amount: "5432.56",
                      currency: "LKR",
                    ),
                    CodDetailedDashboardWidget(depositTitle: "Total COD to be deposited", depositAmount: "240.00", handTitle: "Total COD in Hand", handAmount: "240.00"),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => OrderList(
                                          orderType: 'Pickup',
                                          selectedTab: 3,
                                        )));
                          },
                          child: PickedupCardWidget(
                            title: "Total Picked Up",
                            amount: orderStats['pickedUp'].toString(),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => OrderList(
                                          orderType: 'Delivery',
                                          selectedTab: 3,
                                        )));
                          },
                          child: PickedupCardWidget(
                            title: "Total Delivered",
                            amount: orderStats['delivered'].toString(),
                          ),
                        )
                      ],
                    )
                  ],
                );
              } else {
                return LoadingIndicator();
              }
            } catch (e) {
              print(e);
              return LoadingIndicator();
            }
          },
        ),
      ),
    );
  }
}
