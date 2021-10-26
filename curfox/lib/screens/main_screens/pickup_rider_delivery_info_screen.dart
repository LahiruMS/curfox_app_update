import 'package:curfox/Infrastructure/models/order.dart';
import 'package:curfox/screens/return_screen.dart';
import 'package:curfox/screens/widgets/deliveryform.dart';
import 'package:flutter/material.dart';

class PickUpRiderDeliveryInfoScreen extends StatefulWidget {
  Order detailDocument;
  PickUpRiderDeliveryInfoScreen(this.detailDocument);
  // const DScreen({Key? key}) : super(key: key);

  @override
  _PickUpRiderDeliveryInfoScreenState createState() =>
      _PickUpRiderDeliveryInfoScreenState();
}

class _PickUpRiderDeliveryInfoScreenState
    extends State<PickUpRiderDeliveryInfoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Delivery Details"),
      ),
      body: ListView(
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                Text(
                  widget.detailDocument.waybill_number,
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      fontWeight: FontWeight.w900),
                ),
                SizedBox(
                  height: 26,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Date",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      "2021/07/16",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Customer Name",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      widget.detailDocument.customer_name,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Delivery \nAddress",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      widget.detailDocument.customer_address,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Phone Number",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      widget.detailDocument.customer_phone,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "City",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      widget.detailDocument.city.name,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    )
                  ],
                ),
                SizedBox(
                  height: 35,
                ),

                //delviery status
                widget.detailDocument.status.key == "key_13"
                    ? deliveryStatusDelivered()
                    : widget.detailDocument.status.key == "key_13"
                        ? deliveryRiderPickedUp()
                        : widget.detailDocument.status.key == "key_5"
                            ? deliveryStatusPending() 
                            : 
                             widget.detailDocument.status.key == "key_2" ? 
                            
                            deliveryRiderPickedUp() : deliveryRiderPickedUp()

                // deliveryStatusPending()
                // deliveryStatusReturned()
                //  deliveryStatusPartialDeliverd()
              ],
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
          ),
          Image.asset(
            "assets/riderimg.jpg",
            width: 200,
            height: 300,
          )
        ],
      ),
    );
  }

  Widget deliveryStatusPending() {
    return Container(
        child: Column(children: [
      Text(
        "PENDING",
        style: TextStyle(
            color: Colors.black, fontSize: 30, fontWeight: FontWeight.w900),
      ),
      ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(Colors.orange),
        ),
        onPressed: () {},
        child: Text("PARTIAL DELIVERY?"),
      ),
      SizedBox(
        height: 10,
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(Colors.red),
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) {
                return ReturnScreen();
              }));
            },
            child: Text("RETURN"),
          ),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor:
                  MaterialStateProperty.all<Color>(Color(0xFF1E73BE)),
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) {
                return DeliveryForm();
              }));
            },
            child: Text("DELIVERY"),
          ),
        ],
      )
    ]));
  }

  Widget deliveryStatusDelivered() {
    return Container(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Delivered",
          style: TextStyle(
              color: Color(0xFF1E73BE),
              fontSize: 35,
              fontWeight: FontWeight.w900),
        ),
        Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(30)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 3,
                  blurRadius: 4,
                  offset: Offset(0, 2), // changes position of shadow
                ),
              ],
            ),
            child: Icon(
              Icons.done,
              color: Color(0xFF1E73BE),
              size: 30,
            ))
      ],
    ));
  }

  Widget deliveryStatusReturned() {
    return Container(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "RETURNED",
          style: TextStyle(
              color: Color(0xFFBD3C3C),
              fontSize: 35,
              fontWeight: FontWeight.w900),
        ),
      ],
    ));
  }

  Widget deliveryStatusPartialDeliverd() {
    return Container(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.orange,
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 8),
          child: Text(
            "PARTIAL DELIVERY",
            style: TextStyle(
                color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Delivered",
              style: TextStyle(
                  color: Color(0xFF1E73BE),
                  fontSize: 35,
                  fontWeight: FontWeight.w900),
            ),
            Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 3,
                      blurRadius: 4,
                      offset: Offset(0, 2), // changes position of shadow
                    ),
                  ],
                ),
                child: Icon(
                  Icons.done,
                  color: Color(0xFF1E73BE),
                  size: 30,
                ))
          ],
        ),
      ],
    ));
  }

//
  Widget deliveryRiderPickedUp() {
    return Container(
        child: Column(
          
          children: [
            Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
            Text(
              "PICKED UP",
              style: TextStyle(
                  color: Color(0xFF1E73BE),
                  fontSize: 35,
                  fontWeight: FontWeight.w900),
            ),
            
            Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 3,
                      blurRadius: 4,
                      offset: Offset(0, 2), // changes position of shadow
                    ),
                  ],
                ),
                child: Icon(
                  Icons.done,
                  color: Color(0xFF1E73BE),
                  size: 30,
                ))
      ],
    ),

    Container(
          width: 200,
          height: 40,
          margin: EdgeInsets.symmetric(horizontal: 2),
          padding: EdgeInsets.all(3),
          child: Text(
            "DISPATCH",
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800),
          ),
          alignment: Alignment.center,
         
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blueAccent),
            color: Colors.red,
            borderRadius: BorderRadius.all(Radius.circular(200)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
        ),
          ],
        ));
  }
}
