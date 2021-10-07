import 'package:curfox/models/order.dart';
import 'package:curfox/screens/delivered_list_screen.dart';
import 'package:curfox/screens/delivery_detailed_screen.dart';
import 'package:curfox/screens/deliveryform.dart';
import 'package:curfox/screens/mainScreen.dart';
import 'package:curfox/screens/pickup_list_screen.dart';
import 'package:curfox/screens/profile.dart';
import 'package:curfox/services/api_service.dart';
import 'package:curfox/widgets/cod_detailed_dashboard.dart';
import 'package:curfox/widgets/pending_card.dart';
import 'package:curfox/widgets/pickedup_cards.dart';
import 'package:curfox/widgets/total_earning_widget.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:skeleton_loader/skeleton_loader.dart';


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
    futureOrders = ApiService.fetchOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:
              new Center(child: new Text('HOME', textAlign: TextAlign.center)),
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
        body: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return MainScreen();
                      }));
                    },
                    child: FutureBuilder<List<Order>>(
                        future: futureOrders,
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            List<Order> data = snapshot.data!;
                            return PendingCardWidget(
                                title: "Pending Pickup",
                                amount: snapshot.data?.length.toString() ?? '',
                                types: "ORDERS");
                          } else if (snapshot.hasError) {
                            return Text('${snapshot.error}');
                          }
                          return Shimmer(
                              child: Container(
                                width: 100,
                                height: 100,
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment(0.8,
                                    0.0), // 10% of the width, so there are ten blinds.
                                colors: <Color>[
                                  Color(0xffee0000),
                                  Color(0xffeeee00)
                                ],
                              ));

                          //CircularProgressIndicator();
                        })),
                GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return 
                        //MyTest();

                        MainScreen();
                      }));
                    },
                    child: FutureBuilder<List<Order>>(
                        future: futureOrders,
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            List<Order> data = snapshot.data!;
                            return PendingCardWidget(
                                title: "Pending Delivery",
                                amount: snapshot.data?.length.toString() ?? '',
                                types: "ORDERS");
                          } else if (snapshot.hasError) {
                            return Text('${snapshot.error}');
                          }
                          return const CircularProgressIndicator();
                        })),
              ],
            ),
            TotalEarningCardWidget(
              title: "Total Earning",
              amount: "5432.56",
              currency: "LKR",
            ),
            CodDetailedDashboardWidget(
                depositTitle: "Total COD to be deposited",
                depositAmount: "240.00",
                handTitle: "Total COD in Hand",
                handAmount: "240.00"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return PickedUpListScreen();
                      }));
                    },
                    child: FutureBuilder<List<Order>>(
                        future: futureOrders,
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            List<Order> data = snapshot.data!;
                            return PickedupCardWidget(
                              title: "Total Pickedup",
                              amount: snapshot.data?.length.toString() ?? '',
                            );
                          } else if (snapshot.hasError) {
                            return Text('${snapshot.error}');
                          }
                          return const CircularProgressIndicator();
                        })),
                GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return DeliveryDetailedScreen();
                      }));
                    },
                    child: FutureBuilder<List<Order>>(
                        future: futureOrders,
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            List<Order> data = snapshot.data!;
                            return GestureDetector(
                              onTap: (){
                                 Navigator.push(context,
                                    MaterialPageRoute(builder: (_) {
                                  return DeliverdListScreen();
                                }));
                              },
                              child: PickedupCardWidget(
                                  title: "Total Delivered", amount: "23"),
                            );
                          } else if (snapshot.hasError) {
                            return Text('${snapshot.error}');
                          }
                          return const CircularProgressIndicator();
                        }))
              ],
            )
          ],
        ));
  }
}
