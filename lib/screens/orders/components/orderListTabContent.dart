import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/widgets/noDataComponent.dart';
import 'package:curfox/screens/orders/components/orderUpdateDialog.dart';
import 'package:curfox/screens/orders/orderDetails.dart';
import 'package:curfox/screens/orders/orderRemarks.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/paginationBar.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class OrderListTabContent extends StatefulWidget {
  const OrderListTabContent({Key? key, required this.orderStatusKey, this.allOrders = false, required this.showDetailedInfo}) : super(key: key);
  final String orderStatusKey;
  final bool allOrders;
  final bool showDetailedInfo;

  @override
  _OrderListTabContentState createState() => _OrderListTabContentState();
}

class _OrderListTabContentState extends State<OrderListTabContent> {
  late ScrollController _controller;
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();
  final List<String> noFurtherUpdates = [
    Constants.orderKeys['dispatched']!,
    Constants.orderKeys['delivered']!,
    Constants.orderKeys['partiallyDelivered']!,
    Constants.orderKeys['delivered-pickup']!,
    Constants.orderKeys['returned']!,
    "All",
  ];
  bool submitSelected = false;
  List<String> selectedWaybills = [];

  int page = 1;
  bool _hasNextPage = true;
  int perPage = 10;
  dynamic progress;

  @override
  void initState() {
    _controller = new ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void setPageLimit(value){
    perPage = int.parse(value);
    _refresh();
    Navigator.of(context).pop();
  }

  Future<dynamic> _refresh() async {
    setState(() {
      selectedWaybills.clear();
    });
    return false;
  }

  Future<dynamic> _getOrders() async {
    return await OrderService.fetchOrders('filter[status]=${widget.orderStatusKey}', page: page, perPage: perPage);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: _refreshIndicatorKey,
      onRefresh: _refresh,
      color: AppColors.primary,
      child: ProgressHUD(
        child: Builder(builder: (context) {
          progress = ProgressHUD.of(context);
          return FutureBuilder<dynamic>(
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
                          child: Theme(
                            data: ThemeData(
                              canvasColor: Colors.transparent,
                              shadowColor: Colors.black.withOpacity(0.2),
                            ),
                            child: ReorderableListView.builder(
                              onReorder: (oldIndex, newIndex) async {
                                oldIndex-=1;
                                newIndex-=1;
                                if(oldIndex!= -1 && newIndex!=-1) {
                                  Order order = orders[oldIndex];
                                  OrderService.updateRiderSortIndex(int.parse(order.id), order.riderSortIndex, orders[newIndex].riderSortIndex);
                                  orders.removeAt(oldIndex);
                                  orders.insert(newIndex, order);
                                }
                              },
                              scrollController: _controller,
                              itemCount: orders.length + 1,
                              itemBuilder: (BuildContext context, int index) {
                                if (index == 0) {
                                  return !widget.allOrders && !noFurtherUpdates.contains(widget.orderStatusKey.contains(',') ? widget.orderStatusKey.split(',')[1] : widget.orderStatusKey)
                                      ? Row(
                                          key:Key('button_row'),
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            submitSelected
                                                ? Container(
                                                    margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                                    child: RoundedButton(
                                                      text: "Update",
                                                      buttonColor: AppColors.primary,
                                                      horizontalPadding: !submitSelected ? 30 : 40,
                                                      paddingTop: 10,
                                                      borderRadius: 10,
                                                      onPressed: () async {
                                                        if (selectedWaybills.isNotEmpty) {
                                                          return showDialog(
                                                              context: context,
                                                              builder: (BuildContext context) {
                                                                return OrderUpdateDialog(orderStatusKey: widget.orderStatusKey, selectedWaybills: selectedWaybills, refresh: _refresh);
                                                              });
                                                        } else {
                                                          await showCoolAlert(context, false, "No waybills selected");
                                                        }
                                                      },
                                                    ),
                                                  )
                                                : Container(),
                                            Container(
                                              margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                              child: RoundedButton(
                                                text: !submitSelected ? "Select all" : "Cancel",
                                                buttonColor: !submitSelected ? AppColors.primary : AppColors.red['light']!,
                                                horizontalPadding: !submitSelected ? 30 : 37,
                                                paddingTop: 10,
                                                borderRadius: 10,
                                                onPressed: () {
                                                  setState(() {
                                                    selectedWaybills.clear();
                                                    if (!submitSelected) {
                                                      for (dynamic order in snapshot.data["data"]!) {
                                                        selectedWaybills.add(order['waybill_number']);
                                                      }
                                                    }
                                                    submitSelected = !submitSelected;
                                                  });
                                                },
                                              ),
                                            ),
                                          ],
                                        )
                                      : Container(key:Key('button_row'));
                                } else {
                                  String key = orders[index - 1].status.key;
                                  dynamic status = Constants.orderStatusMap[key]!['name'];
                                  dynamic statusColor = Constants.orderStatusMap[key]!['color'];
                                  String waybillNo = orders[index - 1].waybillNo;
                                  String orderID = orders[index - 1].id;
                                  int remarks = orders[index - 1].remarks;
                                  return Row(
                                    key:Key(waybillNo),
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AnimatedContainer(
                                        duration: Duration(milliseconds: 200),
                                        width: submitSelected ? 60 : 0,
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
                                              child: submitSelected
                                                  ? Icon(
                                                      Icons.check,
                                                      color: selectedWaybills.contains(waybillNo) ? Colors.white : Colors.black,
                                                    )
                                                  : Container(),
                                            ),
                                          ),
                                        ),
                                      ),
                                      AnimatedContainer(
                                        duration: Duration(milliseconds: 200),
                                        width: submitSelected ? MediaQuery.of(context).size.width - 60 : MediaQuery.of(context).size.width,
                                        child: GestureDetector(
                                          onTap: () {
                                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderDetail(orderID: orders[index - 1].id)));
                                          },
                                          child: AnimatedContainer(
                                            duration: Duration(milliseconds: 200),
                                            margin: EdgeInsets.only(left: !submitSelected ? 20 : 0, top: 10, right: 20, bottom: 10),
                                            width: double.infinity,
                                            height: widget.showDetailedInfo ? 80 : 50,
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
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        FittedBox(
                                                          fit: BoxFit.fitWidth,
                                                          child: Text(
                                                            orders[index - 1].waybillNo,
                                                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
                                                          ),
                                                        ),
                                                        FittedBox(
                                                          fit: BoxFit.fitWidth,
                                                          child: Text(
                                                            orders[index - 1].customerName,
                                                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 13),
                                                          ),
                                                        ),
                                                        widget.showDetailedInfo? Padding(
                                                        padding: const EdgeInsets.fromLTRB(0, 2, 0, 0),
                                                        child: FittedBox(
                                                          child: Text(
                                                            orders[index - 1].customerAddress,
                                                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 13),
                                                          ),
                                                        ),
                                                        ): Container(),
                                                      ],
                                                    ),

                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    padding: EdgeInsets.only(left: 10, right: 10),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderReviews(orderID: orderID)));
                                                      },
                                                      child: Icon(
                                                        Icons.chat,
                                                        color: remarks != 0 ? AppColors.primary : Colors.black,
                                                      ),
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
                                      ),
                                    ],
                                  );
                                }
                              },
                            ),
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
                            }, perPage: perPage, setPageLimit: setPageLimit),
                      ],
                    ),
                  );
                } else {
                  return NoDataComponent(
                      orderStatusKey: widget.allOrders ? 'All' : (widget.orderStatusKey.contains(',') ? widget.orderStatusKey.split(',')[1] : widget.orderStatusKey), animationFile: 'emptyBox');
                }
              } else {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                  child: LoadingIndicator(),
                );
              }
            },
          );
        }),
      ),
    );
  }
}
