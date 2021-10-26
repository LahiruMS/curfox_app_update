import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/delivery_detailed_screen.dart';
import 'package:curfox/screens/main_screens/delivery_rider_screen.dart';
import 'package:curfox/screens/main_screens/pickup_rider_screen.dart';
import 'package:curfox/screens/orders/orderList.dart';
import 'package:curfox/screens/profile/profile.dart';
import 'package:curfox/screens/homePage/components/cod_detailed_dashboard.dart';
import 'package:curfox/screens/widgets/pending_card.dart';
import 'package:curfox/screens/homePage/components/pickedup_cards.dart';
import 'package:curfox/screens/homePage/components/total_earning_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
      toPickup: toPickup,
      toDeliver: toDeliver,
      pickedUp: pickedUp,
      delivered: delivered,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: new Center(child: new Text('HOME', textAlign: TextAlign.center)),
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
              Navigator.push(context, MaterialPageRoute(builder: (_) => Profile()));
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
                  onTap: () {},
                  child: Icon(
                    Icons.menu_rounded,
                    size: 40,
                  ),
                )),
          ],
        ),
        body: FutureBuilder<List<Order>>(
          future: futureOrders,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              dynamic orderStats = fetchOrderStats(snapshot.data);
              return ListView(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) {
                            return OrderList(orderType: 'Pickup');
                          }));
                        },
                        child: PendingCardWidget(
                          title: "Pending Pickup",
                          amount: orderStats['toPickup'],
                          types: "ORDERS",
                        ),
                      ),
                      GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) {
                              return OrderList(orderType: 'Delivery');
                            }));
                          },
                          child: PendingCardWidget(title: "Pending Delivery", amount: orderStats['toDeliver'], types: "ORDERS")),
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
                          Navigator.push(context, MaterialPageRoute(builder: (_) {
                            return PickupRiderScreen();
                          }));
                        },
                        child: PickedupCardWidget(
                          title: "Total Pickedup",
                          amount: orderStats['pickedUp'],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) {
                            return DeliveryDetailedScreen();
                          }));
                        },
                        child: PickedupCardWidget(title: "Total Delivered", amount: orderStats['delivered']),
                      )
                    ],
                  )
                ],
              );
            } else {
              return CircularProgressIndicator();
            }
          },
        ));
  }
}
