import 'package:curfox/screens/homepage.dart';
import 'package:curfox/screens/widgets/pickup_order/tabs/all_orders_tab.dart';
import 'package:curfox/screens/widgets/pickup_order/tabs/deliverd_orders_tab.dart';
import 'package:curfox/screens/widgets/pickup_order/tabs/pending_orders_tab.dart';
import 'package:curfox/screens/widgets/pickup_order/tabs/returned_orders_tab.dart';
import 'package:curfox/screens/widgets/pickup_rider/tabs/dispatch_tab.dart';
import 'package:curfox/screens/widgets/pickup_rider/tabs/pickedup_tab.dart';
import 'package:curfox/screens/widgets/pickup_rider/tabs/pickup_rider_all_tab.dart';
import 'package:flutter/material.dart';

class PickupRiderScreen extends StatefulWidget {
  const PickupRiderScreen({Key? key}) : super(key: key);

  @override
  _DeliveryState createState() => _DeliveryState();
}

class _DeliveryState extends State<PickupRiderScreen> {
  var currentSelectedValue;
  static const deviceTypes = ["Today", "Tomorrow", "Yesterday"];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          // title: new Center(child: new Text('HOME', textAlign: TextAlign.center)),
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
          leading: GestureDetector(
            onTap: () {
              print("object");
            },
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Icon(
                Icons.account_circle_rounded,
                size: 45,
              ),
            ),
          ),
          actions: <Widget>[
            Padding(
                padding: EdgeInsets.only(right: 5.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (_) => HomePage()));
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
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 60),
                child: Container(
                  //  padding: EdgeInsets.only(left: 65),
                  //alignment: Alignment.centerRight,
                  //   alignment: AlignmentDirectional.centerStart,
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
                  //width:30,
                  // margin: EdgeInsets.only(left: 110, right: 110),

                  // padding: EdgeInsets.symmetric(horizontal: 20),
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
                          items: deviceTypes.map((String value) {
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
                          //width: 327,
                          height: 560,

                          child: TabBarView(
                            children: [
                              PendingOrdersTab(),
                              PickedUpTab(),
                              DispatchedTab(),
                              PickedUpRiderAllTab()
                            ],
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
                              //fontWeight: FontWeight.w700,
                            ),
                            indicator: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.blue,
                            ),
                            tabs: [
                              Tab(
                                text: 'PENDING',
                              ),
                              Tab(
                                text: 'PICKED UP',
                              ),
                              Tab(
                                text: 'DISPATCHED',
                              ),
                              Tab(
                                text: 'ALL',
                              )
                            ]),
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
