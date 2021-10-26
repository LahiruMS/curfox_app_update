// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';

// import 'package:curfox/colors.dart';
// import 'package:curfox/constants.dart';
// import 'package:curfox/models/order.dart';
// import 'package:curfox/screens/main_screens/delivery_rider_delivery_info_screen.dart';
// import 'package:curfox/screens/main_screens/pickup_rider_delivery_info_screen.dart';
// import 'package:curfox/services/orderService.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:http/http.dart' as http;

// class PendingOrdersTab extends StatefulWidget {
//   const PendingOrdersTab({Key? key}) : super(key: key);

//   @override
//   _PendingOrdersTabState createState() => _PendingOrdersTabState();
// }

// class _PendingOrdersTabState extends State<PendingOrdersTab> {
//   late Future<List<Order>> futureOrders;

//   @override
//   void initState() {
//     super.initState();
//     futureOrders = ApiService.fetchOrders();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: FutureBuilder<List<Order>>(
//           future: futureOrders,
//           builder: (context, snapshot) {
//             if (snapshot.hasData) {
//               List<Order> data = snapshot.data!;
//               return ListView.builder(
//                   itemCount: data.length,
//                   itemBuilder: (BuildContext context, int index) {
                    
//                     return snapshot.data![index].status.key == Constants.RiderPending //key12
//                         ? GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) =>
//                                           PickUpRiderDeliveryInfoScreen(snapshot.data![index])));
//                             },
//                             child: Container(
//                               margin: EdgeInsets.only(
//                                   left: 20, right: 20, bottom: 20),
//                               width: double.infinity,
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.grey.withOpacity(0.7),
//                                     blurRadius: 5,
//                                     offset: Offset(2, 2),
//                                   ),
//                                 ],
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Expanded(
//                                       flex: 4,
//                                       child: Padding(
//                                           padding: EdgeInsets.only(left: 20),
//                                           child: Text(
//                                             data[index].waybill_number,
//                                             style: TextStyle(
//                                                 color: Colors.black,
//                                                 fontWeight: FontWeight.bold,
//                                                 fontSize: 17),
//                                           ))),
//                                   Expanded(
//                                       flex: 2,
//                                       child: Container(
//                                           height: double.infinity,
//                                           decoration: BoxDecoration(
//                                             color: snapshot.data![index].status
//                                                         .color ==
//                                                     'primary'
//                                                 ? AppColors.primary
//                                                 : snapshot.data![index].status
//                                                             .color ==
//                                                         'success'
//                                                     ? AppColors.success
//                                                     : snapshot.data![index]
//                                                                 .status.color ==
//                                                             'fail'
//                                                         ? AppColors.fail
//                                                         : AppColors.primary,
//                                             borderRadius:
//                                                 BorderRadius.circular(10),
//                                           ),
//                                           child: Center(
//                                               child: Text(
//                                             (() {
//                                               if (snapshot.data![index].status
//                                                       .key ==
//                                                   "key_5") {
//                                                 return "Rider Assigned";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_6") {
//                                                 return "Picked Up";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_7") {
//                                                 return "Delivered pickup rider";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_8") {
//                                                 return "Dispaych";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_12") {
//                                                 return "Rider Assigned";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_13") {
//                                                 return "Delivered";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_14") {
//                                                 return "Partially Delivered";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_2") {
//                                                 return "2 ";
//                                               } else if (snapshot.data![index]
//                                                       .status.key ==
//                                                   "key_1") {
//                                                 return "1";
//                                               }

//                                               return "All";
//                                             })(),
//                                             style: TextStyle(
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.bold,
//                                                 fontSize: 20),
//                                           ))))
//                                 ],
//                               ),
//                             ),
//                           )
//                         : Container();
//                   });
//             } else if (snapshot.hasError) {
//               return Text("${snapshot.error}");
//             }
//             // By default show a loading spinner.
//             return CircularProgressIndicator();
//           },
//         ),
//       ),
//     );
//   }
// }
