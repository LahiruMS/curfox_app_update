import 'package:curfox/helpers/constants.dart';
import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/orderDetails.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';

class OrderListTabContent extends StatefulWidget {
  const OrderListTabContent({Key? key, required this.orderStatusKey, required this.day, required this.orderType}) : super(key: key);
  final String orderStatusKey;
  final String day;
  final String orderType;

  @override
  _OrderListTabContentState createState() => _OrderListTabContentState();
}

class _OrderListTabContentState extends State<OrderListTabContent> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Order>>(
      future: OrderService.fetchOrders(key: widget.orderStatusKey, day: widget.day),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (BuildContext context, int index) {
                String key = snapshot.data![index].status.key;
                dynamic status = Constants.orderStatusRenderMap[key]!['name'];
                dynamic statusColor = Constants.orderStatusRenderMap[key]!['color'];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OrderDetail(orderID: snapshot.data![index].id, orderType: widget.orderType)));
                  },
                  child: Container(
                    margin: EdgeInsets.only(left: 20, top: 10, right: 20, bottom: 10),
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.7),
                          blurRadius: 5,
                          offset: Offset(2, 2),
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                            flex: 4,
                            child: Padding(
                                padding: EdgeInsets.only(left: 20),
                                child: Text(
                                  snapshot.data![index].waybill_number,
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 17),
                                ))),
                        Expanded(
                          flex: 2,
                          child: Container(
                            height: double.infinity,
                            decoration: BoxDecoration(
                              color: statusColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                status,
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17),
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
          return LoadingIndicator();
        }
      },
    );
  }
}
