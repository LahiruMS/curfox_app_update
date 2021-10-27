import 'dart:typed_data';

import 'package:curfox/screens/orders/components/layout.dart';
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';

class OrderDelivery extends StatefulWidget {
  const OrderDelivery({Key? key}) : super(key: key);

  @override
  _OrderDeliveryState createState() => _OrderDeliveryState();
}

class _OrderDeliveryState extends State<OrderDelivery> {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 1,
    penColor: Colors.red,
    exportBackgroundColor: Colors.blue,
    onDrawStart: () => print('onDrawStart called!'),
    onDrawEnd: () => print('onDrawEnd called!'),
  );

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => print('Value changed'));
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OrderDetailLayout(
      child: Column(children: [
        Text(
          "Receiver Name",
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w900),
        ),
        SizedBox(
          height: 10,
        ),
        TextField(
          obscureText: false,
          decoration: InputDecoration(
              enabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              hintText: 'Enter the name'),
        ),
        SizedBox(
          height: 15,
        ),
        Text(
          "Receiver ID",
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w900),
        ),
        SizedBox(
          height: 10,
        ),
        TextField(
          obscureText: false,
          decoration: InputDecoration(
              enabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20.0)),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              hintText: 'Enter the ID'),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          "Signature",
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w900),
        ),
        SizedBox(
          height: 10,
        ),
        Signature(
          controller: _controller,
          height: 150,
          width: double.infinity,
          backgroundColor: Colors.grey,
        ),
        Container(
          decoration: const BoxDecoration(color: Colors.black),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, mainAxisSize: MainAxisSize.max, children: <Widget>[
            //SHOW EXPORTED IMAGE IN NEW ROUTE
            TextButton(
              child: Text("Done"),
              onPressed: () async {
                if (_controller.isNotEmpty) {
                  final Uint8List? data = await _controller.toPngBytes();
                  if (data != null) {
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) {
                          return Scaffold(
                            appBar: AppBar(),
                            body: Center(
                              child: Container(
                                color: Colors.grey[300],
                                child: Image.memory(data),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                }
              },
            ),
            //CLEAR CANVAS
            TextButton(
              child: Text("Clear"),
              onPressed: () {
                setState(() => _controller.clear());
              },
            ),
          ]),
        )
      ]),
    );
  }
}
