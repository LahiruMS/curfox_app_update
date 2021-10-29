import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/components/noOrderComponent.dart';
import 'package:curfox/screens/orders/orderDetails.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';

class OrderListTabContent extends StatefulWidget {
  const OrderListTabContent({Key? key, required this.orderStatusKey}) : super(key: key);
  final String orderStatusKey;

  @override
  _OrderListTabContentState createState() => _OrderListTabContentState();
}

class _OrderListTabContentState extends State<OrderListTabContent> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();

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
              return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (BuildContext context, int index) {
                    String key = snapshot.data![index].status.key;
                    dynamic status = Constants.orderStatusRenderMap[key]!['name'];
                    dynamic statusColor = Constants.orderStatusRenderMap[key]!['color'];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderDetail(orderID: snapshot.data![index].id)));
                      },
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
                                    child: Text(
                                      snapshot.data![index].waybillNo,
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
                    );
                  });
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
