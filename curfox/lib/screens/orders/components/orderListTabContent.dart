import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/components/noOrderComponent.dart';
import 'package:curfox/screens/orders/orderDetails.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';

class OrderListTabContent extends StatefulWidget {
  const OrderListTabContent({Key? key, required this.orderStatusKey}) : super(key: key);
  final String orderStatusKey;

  @override
  _OrderListTabContentState createState() => _OrderListTabContentState();
}

class _OrderListTabContentState extends State<OrderListTabContent> {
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

  @override
  void initState() {
    super.initState();
  }

  Future<dynamic> _getOrders() async {
    return OrderService.fetchOrders(key: widget.orderStatusKey, day: StateHelpers.selectedDay);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: _refreshIndicatorKey,
      onRefresh: _getOrders,
      color: AppColors.primary,
      child: FutureBuilder<dynamic>(
        future: _getOrders(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            if (snapshot.data!.isNotEmpty) {
              return NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (overscroll) {
                  overscroll.disallowGlow();
                  return false;
                },
                child: ListView.builder(
                    physics: const ClampingScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: snapshot.data!.length + 1,
                    itemBuilder: (BuildContext context, int index) {
                      if (index == 0) {
                        return !noFurtherUpdates.contains(widget.orderStatusKey)
                            ? Row(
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
                                            onPressed: () {
                                              showConfirmDialog(context, () {});
                                            },
                                          ),
                                        )
                                      : Container(),
                                  Container(
                                    margin: EdgeInsets.fromLTRB(0, 0, 20, 10),
                                    child: RoundedButton(
                                      text: !submitSelected ? "Bulk Submit" : "Cancel",
                                      buttonColor: !submitSelected ? AppColors.primary : AppColors.red['light']!,
                                      horizontalPadding: !submitSelected ? 30 : 40,
                                      paddingTop: 10,
                                      borderRadius: 10,
                                      onPressed: () {
                                        setState(() {
                                          submitSelected = !submitSelected;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              )
                            : Container();
                      } else {
                        String key = snapshot.data![index - 1].status.key;
                        dynamic status = Constants.orderStatusRenderMap[key]!['name'];
                        dynamic statusColor = Constants.orderStatusRenderMap[key]!['color'];
                        String waybillNo = snapshot.data![index - 1].waybillNo;
                        return Row(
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
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderDetail(orderID: snapshot.data![index - 1].id)));
                                },
                                child: Container(
                                  margin: EdgeInsets.only(left: !submitSelected ? 20 : 0, top: 10, right: 20, bottom: 10),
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
                                              child: Text(
                                                snapshot.data![index - 1].waybillNo,
                                                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
                                              ))),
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
                    }),
              );
            } else {
              return NoOrderComponent(orderStatusKey: widget.orderStatusKey);
            }
          } else {
            return Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
              child: LoadingIndicator(),
            );
          }
        },
      ),
    );
  }
}
