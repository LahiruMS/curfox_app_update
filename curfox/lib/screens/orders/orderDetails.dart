import 'dart:async';
import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/orders/components/customerInformation.dart';
import 'package:curfox/screens/orders/components/layout.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class OrderDetail extends StatefulWidget {
  const OrderDetail({Key? key, required this.orderID}) : super(key: key);
  final String orderID;

  @override
  _OrderDetailState createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail> {
  late Future<Order> orderFuture;

  @override
  void initState() {
    super.initState();
    orderFuture = OrderService.fetchOrderByID(widget.orderID);
  }


  @override
  Widget build(BuildContext context) {
    return OrderDetailLayout(
      child: FutureBuilder<Order>(
        future: orderFuture ,
        builder: (BuildContext context, AsyncSnapshot<Order> snapshot){
            if(snapshot.hasData){
              return Container(
                  height: MediaQuery.of(context).size.height*0.4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomerInformation(order:snapshot.data),

                    ],
                  )
              );
            }else{
              return Container(
                height: MediaQuery.of(context).size.height*0.4,
                  child: LoadingIndicator()
              );
            }
        },
      ),
    );
  }
}
