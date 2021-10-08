import 'package:flutter/material.dart';

Container bar(String text, String delevery) {
  return Container(
    margin: EdgeInsets.only(left: 20, right: 20, bottom: 20),
    width: double.infinity,
    height: 50,
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.7),
          blurRadius: 5,
          offset: Offset(2, 2),
        ),
      ],
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      children: [
        Expanded(
            flex: 4,
            child: Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text(
                  text,
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 17),
                ))),
        Expanded(
            flex: 2,
            child: Container(
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                    child: Text(
                  delevery,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ))))
      ],
    ),
  );
}

Container tab() {
  return Container(
    child: ListView(
      children: [
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
        bar("AT12341", "Delevered"),
      ],
    ),
  );
}
