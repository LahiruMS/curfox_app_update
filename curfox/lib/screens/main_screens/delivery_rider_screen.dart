import 'package:curfox/screens/homescreen/homePage.dart';
import 'package:curfox/screens/profile/profile.dart';
import 'package:curfox/screens/widgets/delivery_rider/tabs/all_delivery_tab.dart';
import 'package:curfox/screens/widgets/delivery_rider/tabs/delivered_delivery_tab.dart';
import 'package:curfox/screens/widgets/delivery_rider/tabs/pending_delivery_tab.dart';
import 'package:curfox/screens/widgets/delivery_rider/tabs/returned_delivery_tab.dart';
import 'package:flutter/material.dart';

class DeliveryRiderScreen extends StatefulWidget {
  const DeliveryRiderScreen({Key? key}) : super(key: key);

  @override
  _DeliveryRiderScreenState createState() => _DeliveryRiderScreenState();
}

class _DeliveryRiderScreenState extends State<DeliveryRiderScreen> {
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
            child: Text("Delivery RIDER"),
          ),
          leading: GestureDetector(
            onTap: () {
               Navigator.push(
                  context, MaterialPageRoute(builder: (_) => Profile()));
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
                              PendingDeliveryTab(),
                              DeliveredDeliveryTab(),
                              ReturnedDeliveryTab(),
                              DeliverRiderAllTab(),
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
