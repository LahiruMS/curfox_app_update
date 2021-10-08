
import 'package:curfox/screens/widgets/pickup_order/tabs/all_orders_tab.dart';
import 'package:curfox/screens/widgets/pickup_order/tabs/deliverd_orders_tab.dart';
import 'package:curfox/screens/widgets/pickup_order/tabs/pending_orders_tab.dart';
import 'package:curfox/screens/widgets/pickup_order/tabs/returned_orders_tab.dart';
import 'package:flutter/material.dart';


class Delivery extends StatefulWidget {
  const Delivery({Key? key}) : super(key: key);

  @override
  _DeliveryState createState() => _DeliveryState();
}

class _DeliveryState extends State<Delivery> {
  var currentSelectedValue;
  static const deviceTypes = ["Today", "Tomorrow", "Yesterday"];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white,
          child: ListView(
            children: [
            SizedBox(height: 20),
             
              Padding(
                padding: const EdgeInsets.symmetric(vertical:8.0, horizontal: 60),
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
                             // MyTest(),
                            PendingOrdersTab(),
                            DeliveredOrdersTab(),
                            ReturnedOrdersTab(),
                            AllOrdersTab()
                        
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
                                text: 'DELIVERED',
                               
                              ),
                              Tab(
                                text: 'RETURNED',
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
