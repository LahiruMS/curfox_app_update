import 'package:curfox/helpers/customIcons.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/models/order.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/homePage/components/modalBottomSheet.dart';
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
  late Future<dynamic> futureOrders;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<Null> _refresh() async {
    futureOrders = OrderService.fetchOrderSummary();
    setState(() {});
    return null;
  }

  void initializeHelperStates(String orderType, int index) {
    StateHelpers.selectedOrderType = orderType;
    StateHelpers.selectedTabIndex = index;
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
                  GestureDetector(
                      onTap: () {
                        showUtilityOptions(context);
                      },
                      child: Icon(
                        CustomIcons.settings,
                        size: 40,
                      )),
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
          child: FutureBuilder<dynamic>(
            future: futureOrders,
            builder: (context, snapshot) {
              try {
                if (snapshot.hasData) {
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
                                  initializeHelperStates('Pickup', 0);
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList()));
                                },
                                child: PendingCardWidget(
                                  title: "Pending Pickup",
                                  amount: snapshot.data['pickup_pending']['count'].toString(),
                                  types: "ORDERS",
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Delivery', 0);
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList()));
                                },
                                child: PendingCardWidget(title: "Pending Delivery", amount: snapshot.data['delivery_pending']['count'].toString(), types: "ORDERS"),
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
                                  initializeHelperStates('Pickup', 1);
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList()));
                                },
                                child: PickedupCardWidget(
                                  title: "Total Picked Up",
                                  amount: snapshot.data['picked_up']['count'].toString(),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  initializeHelperStates('Delivery', 1);
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderList()));
                                },
                                child: PickedupCardWidget(
                                  title: "Total Delivered",
                                  amount: snapshot.data['delivered']['count'].toString(),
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
