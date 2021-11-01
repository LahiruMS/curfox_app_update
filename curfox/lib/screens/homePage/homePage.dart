import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/models/order.dart';
import 'package:curfox/helpers/colors.dart';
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
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();
  late Future<List<Order>> futureOrders;
  late int totalPickups;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<Null> _refresh() async {
    futureOrders = OrderService.fetchOrders();
    setState(() {});
    return null;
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
      } else if (order.status.key == Constants.orderKeys['delivered'] || order.status.key == Constants.orderKeys['delivered-pickup']) {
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

  void initializeHelperStates(String orderType) {
    StateHelpers.selectedOrderType = orderType;
    StateHelpers.selectedDay = 'Today';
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
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Text("HOME"),
                ),
              ),
              Row(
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
                  Spacer(),
                ],
              )
            ],
          ),
          backgroundColor: AppColors.primary,
          shape: ContinuousRectangleBorder(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(50.0),
              bottomRight: Radius.circular(50.0),
            ),
          ),
          toolbarHeight: MediaQuery.of(context).orientation == Orientation.portrait ? 90 : 70,
        ),
        drawer: Profile(),
        body: RefreshIndicator(
          key: _refreshIndicatorKey,
          onRefresh: _refresh,
          color: AppColors.primary,
          child: FutureBuilder<List<Order>>(
            future: futureOrders,
            builder: (context, snapshot) {
              try {
                if (snapshot.hasData) {
                  dynamic orderStats = fetchOrderStats(snapshot.data);
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          AppColors.blue['bgGradient']!,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Center(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Pickup');
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList()));
                                },
                                child: PendingCardWidget(
                                  title: "Pending Pickup",
                                  amount: orderStats['toPickup'].toString(),
                                  types: "ORDERS",
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Delivery');
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList()));
                                },
                                child: PendingCardWidget(title: "Pending Delivery", amount: orderStats['toDeliver'].toString(), types: "ORDERS"),
                              ),
                            ],
                          ),
                          Align(
                            child: TotalEarningCardWidget(
                              title: "Total Earning",
                              amount: "5432.56",
                              currency: "LKR",
                            ),
                          ),
                          Align(
                            child: CodDetailedDashboardWidget(
                              depositTitle: "Total COD to be deposited",
                              depositAmount: "240.00",
                              handTitle: "Total COD in hand",
                              handAmount: "240.00",
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Pickup');
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => OrderList(
                                                selectedTab: 1,
                                              )));
                                },
                                child: PickedupCardWidget(
                                  title: "Total Picked Up",
                                  amount: orderStats['pickedUp'].toString(),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Delivery');
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => OrderList(
                                                selectedTab: 1,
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
                      ),
                    ),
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
      ),
    );
  }
}
