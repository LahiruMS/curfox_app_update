import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/orders/components/orderListTabContent.dart';
import 'package:curfox/screens/profile/profile.dart';
import 'package:flutter/material.dart';

class OrderList extends StatefulWidget {
  const OrderList({Key? key, required this.orderType}) : super(key: key);
  final String orderType;

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList> {
  var currentSelectedValue;
  static const dates = ["Today", "Tomorrow", "Yesterday"];
  static List<dynamic> tabs = [];

  @override
  void initState() {
    super.initState();
    initializeTabs();
  }

  void initializeTabs() {
    if (widget.orderType == 'Pickup') {
      tabs = [
        {'name': 'PENDING', 'key': Constants.orderKeyQueryParams['pickupPending']},
        {'name': 'PICKED UP', 'key': Constants.orderKeyQueryParams['pickedUp']},
        {'name': 'DISPATCHED', 'key': Constants.orderKeyQueryParams['dispatched']},
        {'name': 'ALL', 'key': 'All'},
      ];
    } else {
      tabs = [
        {'name': 'PENDING', 'key': Constants.orderKeyQueryParams['deliveryPending']},
        {'name': 'DELIVERED', 'key': Constants.orderKeyQueryParams['delivered']},
        {'name': 'RETURNED', 'key': Constants.orderKeyQueryParams['delivered']},
        {'name': 'ALL', 'key': 'All'},
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF1E73BE),
          shape: ContinuousRectangleBorder(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(60.0),
              bottomRight: Radius.circular(60.0),
            ),
          ),
          toolbarHeight: 90.0,
          title: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text("PICKUP RIDER"),
          ),
          actions: <Widget>[
            Padding(
                padding: EdgeInsets.only(right: 5.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Icon(
                      Icons.home,
                      size: 35,
                    ),
                  ),
                )),
          ],
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white,
          child: ListView(
            children: [
              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 60),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.7),
                        blurRadius: 7,
                        offset: Offset(2, 2),
                      ),
                    ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: FormField<String>(
                    builder: (FormFieldState<String> state) {
                      return DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          hint: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "Today",
                              textAlign: TextAlign.center,
                            ),
                          ),
                          value: currentSelectedValue,
                          onChanged: (newValue) {
                            setState(() {
                              currentSelectedValue = newValue;
                            });
                          },
                          items: dates.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Container(
                                  width: 145,
                                  alignment: Alignment.center,
                                  child: Text(
                                    value,
                                    textAlign: TextAlign.center,
                                  )),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              //malisha
              Container(
                //  height: 314,
                child: Stack(
                  children: [
                    // first goes with the sign in signup pages which created after 133 line
                    Column(
                      children: [
                        SizedBox(
                          height: 22,
                        ),
                        Container(
                          padding: EdgeInsets.only(
                            top: 70,
                          ),
                          height: 560,
                          child: TabBarView(
                            children: tabs.map((tab) => OrderListTabContent(orderStatusKey: tab['key'])).toList(),
                          ),
                        ),
                      ],
                    ),

                    //theese are for tabs
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 40,
                        width: 370,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.7),
                              blurRadius: 5,
                              offset: Offset(2, 2),
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: TabBar(
                            unselectedLabelColor: Colors.black,
                            labelStyle: TextStyle(
                              fontSize: 10.5,
                            ),
                            indicator: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.blue,
                            ),
                            tabs: tabs.map((tab) => Tab(text: tab['name'])).toList()),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
