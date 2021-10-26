import 'dart:async';

import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/screens/main_screens/delivery_rider_delivery_info_screen.dart';
import 'package:curfox/services/orderService.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

class DeliveredDeliveryTab extends StatefulWidget {
  const DeliveredDeliveryTab({Key? key}) : super(key: key);

  @override
  _DeliveredDeliveryTabState createState() => _DeliveredDeliveryTabState();
}

class _DeliveredDeliveryTabState extends State<DeliveredDeliveryTab> {
   GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  late ScaffoldMessengerState scaffoldMessenger;
  late Future<List<Order>> futureOrders;

  @override
  void initState() {
    super.initState();
    futureOrders = ApiService.fetchOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder<List<Order>>(
          future: futureOrders,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<Order> data = snapshot.data!;
              return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (BuildContext context, int index) {
                    return (snapshot.data![index].status.key == Constants.deliveryDelivered  || snapshot.data![index].status.key == Constants.deliveryPartialDelivered )
                        ? GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          DeliveryRiderDeliveryInfoScreen(snapshot.data![index])));
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                  left: 20, right: 20, bottom: 20),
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
                                            data[index].waybill_number,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 17),
                                          ))),
                                  Expanded(
                                      flex: 2,
                                      child: Container(
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                            color: snapshot.data![index].status
                                                        .color ==
                                                    'primary'
                                                ? AppColors.primary
                                                : snapshot.data![index].status
                                                            .color ==
                                                        'success'
                                                    ? AppColors.success
                                                    : snapshot.data![index]
                                                                .status.color ==
                                                            'fail'
                                                        ? AppColors.fail
                                                        : AppColors.primary,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Center(
                                              child: Text(
                                            (() {
                                              if (snapshot.data![index].status
                                                      .key ==
                                                  "key_5") {
                                                return "PICKUP RIDER ASSIGNED";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  "key_6") {
                                                return " PICKED UP DISPATCH";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  "key_7") {
                                                return "Delivered pickup rider";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  "key_8") {
                                                return "DISPATCH TO ORIGIN WAREHOUSE";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  "key_12") {
                                                return "Rider Assigned";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  Constants.deliveryDelivered) {
                                                return "Delivered";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  Constants.deliveryPartialDelivered) {
                                                return "Partially Delivered";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  "key_2") {
                                                return "2 ";
                                              } else if (snapshot.data![index]
                                                      .status.key ==
                                                  "key_1") {
                                                return "1";
                                              }

                                              return "All";
                                            })(),
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20),
                                          ))))
                                ],
                              ),
                            ),
                          )
                        : Container();
                  });
            } else if (snapshot.hasError) {
              // return Text("${snapshot.error}");
              scaffoldMessenger.showSnackBar(SnackBar(
                  backgroundColor: AppColors.fail,
                  content: Text("Something went wrong, Please try again!")));
            }
            // By default show a loading spinner.
            return CircularProgressIndicator();
          },
        ),
      ),
    );
  }
}
