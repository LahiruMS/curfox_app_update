import 'package:curfox/helpers/constants.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/orders/components/orderListTabContent.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class OrderList extends StatefulWidget {
  const OrderList({Key? key, required this.orderType, this.selectedTab = 0}) : super(key: key);
  final String orderType;
  final int selectedTab;

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList> {
  var selectedDay = "Today";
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

  Future<bool> _onBackPressed() async {
    Navigator.pushReplacement(
      context,
      PageTransition(type: PageTransitionType.topToBottom, duration: Duration(milliseconds: 250), curve: Curves.ease, child: HomePage()),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: DefaultTabController(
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
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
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
                            borderRadius: BorderRadius.circular(7),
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
                                  value: selectedDay,
                                  onChanged: (newValue) {
                                    setState(() {
                                      selectedDay = newValue!;
                                    });
                                  },
                                  items: ["Today", "Yesterday"].map((String value) {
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
                      Container(
                        height: 40,
                        width: MediaQuery.of(context).size.width * 0.95,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.7),
                              blurRadius: 5,
                              offset: Offset(2, 2),
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: TabBar(
                            unselectedLabelColor: Colors.black,
                            labelStyle: TextStyle(
                              fontSize: 10.5,
                            ),
                            indicator: BoxDecoration(
                              borderRadius: BorderRadius.circular(7),
                              color: Colors.blue,
                            ),
                            tabs: tabs.map((tab) => Tab(text: tab['name'])).toList()),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: tabs
                        .map((tab) => OrderListTabContent(
                              orderStatusKey: tab['key'],
                              day: selectedDay,
                              orderType: widget.orderType,
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
