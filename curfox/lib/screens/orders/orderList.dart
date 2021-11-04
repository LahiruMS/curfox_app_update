import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/screens/homePage/homePage.dart';
import 'package:curfox/screens/orders/components/orderAppBar.dart';
import 'package:curfox/screens/orders/components/orderListTabContent.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class OrderList extends StatefulWidget {
  const OrderList({Key? key}) : super(key: key);

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList> with TickerProviderStateMixin {
  static List<dynamic> tabs = [];
  late TabController _tabController;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, initialIndex: StateHelpers.selectedTabIndex, length: 4);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        StateHelpers.selectedTabIndex = _tabController.index;
      }
    });
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      double currentScrollPosition = _scrollController.position.pixels;
      if (currentScrollPosition > 100) {
        _scrollController.jumpTo(100);
      }
    });
    initializeTabs();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void initializeTabs() {
    if (StateHelpers.selectedOrderType == 'Pickup') {
      tabs = [
        {'name': 'PENDING', 'key': Constants.orderKeys['pickupPending']},
        {'name': 'PICKED UP', 'key': Constants.orderKeys['pickedUp']},
        {'name': 'DISPATCHED', 'key': Constants.orderKeys['dispatched']},
        {'name': 'ALL', 'key': 'All'},
      ];
    } else {
      tabs = [
        {'name': 'PENDING', 'key': Constants.orderKeys['deliveryPending']},
        {'name': 'DELIVERED', 'key': Constants.orderKeys['delivered']},
        {'name': 'RETURNED', 'key': Constants.orderKeys['returned']},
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
      child: Scaffold(
        appBar: orderAppBar(context, onBackPressed: _onBackPressed),
        body: Builder(
          builder: (BuildContext context) {
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white,
                    AppColors.blue['bgGradient']!,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    Container(
                      height: 175,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 60),
                              child: Container(
                                width: 200,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.25),
                                      blurRadius: 12,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: FormField<String>(
                                  builder: (FormFieldState<String> state) {
                                    return InputDecorator(
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: Color(0xFFfdfdff),
                                        contentPadding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                                        errorStyle: TextStyle(color: Colors.redAccent, fontSize: 16.0),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(7),
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                            width: 0,
                                          ),
                                        ),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: StateHelpers.selectedDay,
                                          isDense: true,
                                          onChanged: (newValue) {
                                            setState(() {
                                              StateHelpers.selectedDay = newValue!;
                                            });
                                          },
                                          items: <String>['Today', 'Yesterday'].map<DropdownMenuItem<String>>((String value) {
                                            return DropdownMenuItem<String>(
                                              value: value,
                                              child: Center(
                                                child: Text(
                                                  value,
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black.withOpacity(0.75),
                                                  ),
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        ),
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
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    blurRadius: 12,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(0),
                              ),
                              child: TabBar(
                                  controller: _tabController,
                                  isScrollable: true,
                                  unselectedLabelColor: Colors.black,
                                  indicator: BoxDecoration(
                                    borderRadius: BorderRadius.circular(3),
                                    color: AppColors.primary,
                                  ),
                                  indicatorPadding: EdgeInsets.zero,
                                  labelPadding: EdgeInsets.zero,
                                  tabs: tabs
                                      .map(
                                        (tab) => Tab(
                                          child: Container(
                                            width: MediaQuery.of(context).size.width * 0.25,
                                            child: Text(
                                              tab['name'],
                                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList()),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: MediaQuery.of(context).orientation == Orientation.portrait
                          ? (MediaQuery.of(context).size.height - 175 - Scaffold.of(context).appBarMaxHeight!.toDouble())
                          : MediaQuery.of(context).size.height,
                      child: TabBarView(
                        controller: _tabController,
                        children: tabs
                            .map((tab) => OrderListTabContent(
                                  orderStatusKey: tab['key'],
                                ))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
