import 'package:flutter/material.dart';

class TextFields extends StatelessWidget {
  final String text;
  TextFields(this.text);

  @override
  Widget build(BuildContext context) {
    return  TextField(
        obscureText: true,
        decoration: InputDecoration(
            labelText: text,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            filled: true,
            hintStyle: TextStyle(color: Colors.grey[800]),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 32.0),
                borderRadius: BorderRadius.circular(25.0))),
    
    );
  }
}
