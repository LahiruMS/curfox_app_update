import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/services/orderService.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;


class MyTest extends StatefulWidget {
  const MyTest({Key? key}) : super(key: key);

  @override
  _MyTestState createState() => _MyTestState();
}

class _MyTestState extends State<MyTest> {
  late Future<List<Order>> futureOrders;
  late Future<List<OrderStatus>> futureOrdersStatus;
  
  @override
  void initState() {
    super.initState();
    futureOrders = ApiService.fetchOrders();
    

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fetch Data Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Fetch Data Example'),
        ),
        body:Center(
          child: FutureBuilder <List<Order>>(
            future: futureOrders,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                List<Order> data = snapshot.data!;
                return 
                ListView.builder(
                itemCount: data.length,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    height: 75,
                    color: Colors.white,
                    child: Center(child: Text("${snapshot.data![index].status.key}"),
                  ),);
                }
              );
              } else if (snapshot.hasError) {
                return Text("${snapshot.error}");
              }
              // By default show a loading spinner.
              return CircularProgressIndicator();
            },
          ),
        ),
      
      ),
    );
  }
}
