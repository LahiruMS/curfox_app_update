import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/infrastructure/services/financeService.dart';
import 'package:curfox/screens/deposits/components/depositDetailModal.dart';
import 'package:curfox/screens/deposits/depositList.dart';
import 'package:curfox/screens/widgets/customAppbar.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/noDataComponent.dart';
import 'package:curfox/screens/widgets/paginationBar.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:page_transition/page_transition.dart';

class DepositOrderList extends StatefulWidget {
  const DepositOrderList({Key? key}) : super(key: key);

  @override
  _DepositOrderListState createState() => _DepositOrderListState();
}

class _DepositOrderListState extends State<DepositOrderList> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();

  List<String> selectedWaybills = [];

  int page = 1;
  bool _hasNextPage = true;
  int perPage = 10;
  dynamic progress;

  Future<dynamic> _refresh() async {
    setState(() {
      selectedWaybills.clear();
    });
    return false;
  }

  void setPageLimit(value){
    perPage = int.parse(value);
    _refresh();
    Navigator.of(context).pop();
  }

  Future<dynamic> _getOrders() async {
    String? cachedUserData = await CacheService.getUserData();
    dynamic userData = jsonDecode(cachedUserData!);
    return FinanceService.fetchRiderFinanceOrders(userData['id'], '', page: page, perPage: perPage);
  }

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: DepositList()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        appBar: customAppbar(context, onBackPressed: _onBackPressed, title: "Generate Deposit"),
        body: ProgressHUD(
          child: Builder(
            builder: (BuildContext context) {
              progress = ProgressHUD.of(context);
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
                child: RefreshIndicator(
                  key: _refreshIndicatorKey,
                  onRefresh: _refresh,
                  color: AppColors.primary,
                  child: FutureBuilder<dynamic>(
                    future: _getOrders(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        List responseData = snapshot.data["data"];
                        List<Order> orders = responseData.map((data) => Order.fromJson(data)).toList();
                        if (orders.isNotEmpty) {
                          _hasNextPage = snapshot.data['meta']['current_page'] != snapshot.data['meta']['last_page'];
                          return NotificationListener<OverscrollIndicatorNotification>(
                            onNotification: (overscroll) {
                              overscroll.disallowIndicator();
                              return false;
                            },
                            child: Column(
                              children: [
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: orders.length + 1,
                                    itemBuilder: (BuildContext context, int index) {
                                      if (index == 0) {
                                        return Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.fromLTRB(0, 10, 10, 10),
                                                  child: RoundedButton(
                                                    text: "Generate",
                                                    buttonColor:   selectedWaybills.length > 0
                                                        ? AppColors.primary : AppColors.gray['dark']!,
                                                    horizontalPadding: 20,
                                                    paddingTop: 10,
                                                    borderRadius: 5,
                                                    onPressed: () async {
                                                      if (selectedWaybills.isNotEmpty) {
                                                        return showDialog(
                                                            context: context,
                                                            builder: (BuildContext context) {
                                                              return DepositDetailModal(selectedWaybills: selectedWaybills);
                                                            });
                                                      }
                                                    },
                                                  ),
                                                ),
                                                Container(
                                                  width:118,
                                                  margin: EdgeInsets.fromLTRB(0, 10, 20, 10),
                                                  child: RoundedButton(
                                                    text: selectedWaybills.length == 0 ? "Select all" : "Deselect all",
                                                    buttonColor: selectedWaybills.length == 0 ? AppColors.primary : AppColors.red['light']!,
                                                    horizontalPadding: 20,
                                                    paddingTop: 10,
                                                    borderRadius: 5,
                                                    onPressed: () {
                                                      setState(() {
                                                        if (selectedWaybills.length == 0) {
                                                          for (dynamic order in snapshot.data["data"]!) {
                                                            selectedWaybills.add(order['waybill_number']);
                                                          }
                                                        } else {
                                                          selectedWaybills.clear();
                                                        }
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        );
                                      } else {
                                        String key = orders[index - 1].status.key;
                                        dynamic status = Constants.orderStatusMap[key]!['name'];
                                        dynamic statusColor = Constants.orderStatusMap[key]!['color'];
                                        String waybillNo = orders[index - 1].waybillNo;
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            AnimatedContainer(
                                              duration: Duration(milliseconds: 200),
                                              width: 60,
                                              child: Center(
                                                child: GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      if (selectedWaybills.contains(waybillNo)) {
                                                        selectedWaybills.remove(waybillNo);
                                                      } else {
                                                        selectedWaybills.add(waybillNo);
                                                      }
                                                    });
                                                  },
                                                  child: AnimatedContainer(
                                                      width: 35,
                                                      height: 35,
                                                      duration: Duration(milliseconds: 200),
                                                      decoration: BoxDecoration(
                                                        color: selectedWaybills.contains(waybillNo) ? AppColors.primary : Colors.white,
                                                        borderRadius: BorderRadius.circular(5),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.grey.withOpacity(0.3),
                                                            blurRadius: 8,
                                                            offset: Offset(1, 1),
                                                          ),
                                                        ],
                                                      ),
                                                      child: Icon(
                                                        Icons.check,
                                                        color: selectedWaybills.contains(waybillNo) ? Colors.white : Colors.black,
                                                      )),
                                                ),
                                              ),
                                            ),
                                            AnimatedContainer(
                                              duration: Duration(milliseconds: 200),
                                              width: MediaQuery.of(context).size.width - 60,
                                              child: Container(
                                                margin: EdgeInsets.only(left: 20, top: 10, right: 20, bottom: 10),
                                                width: double.infinity,
                                                height: 50,
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      Colors.white,
                                                      AppColors.blue['bgGradientLight']!,
                                                    ],
                                                    begin: Alignment.topCenter,
                                                    end: Alignment.bottomCenter,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.grey.withOpacity(0.2),
                                                      blurRadius: 12,
                                                      offset: Offset(0, 2),
                                                    ),
                                                  ],
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 3,
                                                      child: Padding(
                                                        padding: EdgeInsets.only(left: 20),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Text(
                                                              waybillNo,
                                                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 2,
                                                      child: Container(
                                                        height: double.infinity,
                                                        decoration: BoxDecoration(
                                                          color: statusColor,
                                                          borderRadius: BorderRadius.only(
                                                            topRight: Radius.circular(10),
                                                            bottomRight: Radius.circular(10),
                                                            topLeft: Radius.circular(3),
                                                            bottomLeft: Radius.circular(3),
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            status,
                                                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                    },
                                  ),
                                ),
                                PaginationBar(
                                    meta: snapshot.data['meta'],
                                    hasNextPage: _hasNextPage,
                                    currentPage: page,
                                    onLeftTap: () {
                                      page--;
                                    },
                                    onRightTap: () {
                                      page++;
                                    },
                                    refreshFunction: () async {
                                      progress.show();
                                      await _getOrders();
                                      progress.dismiss();
                                      setState(() {});
                                    }, perPage:perPage, setPageLimit: setPageLimit),
                              ],
                            ),
                          );
                        } else {
                          return NoDataComponent(
                            animationFile: 'emptyBox',
                            text: 'You have no orders for which deposits can be created',
                          );
                        }
                      } else {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                          child: LoadingIndicator(),
                        );
                      }
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
