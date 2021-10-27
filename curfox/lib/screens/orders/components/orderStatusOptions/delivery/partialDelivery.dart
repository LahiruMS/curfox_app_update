import 'package:flutter/material.dart';

class PartialDelivery extends StatelessWidget {
  const PartialDelivery({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.orange,
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 8),
          child: Text(
            "PARTIAL DELIVERY",
            style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900),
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
              style: TextStyle(color: Color(0xFF1E73BE), fontSize: 35, fontWeight: FontWeight.w900),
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
}
