import 'package:flutter/material.dart';

class EntryField extends StatelessWidget {
  const EntryField({Key? key, required this.controller, required this.obscureText, this.icon, required this.label, required this.hint, this.borderRadius = 30 }) : super(key: key);
  final TextEditingController controller;
  final bool obscureText;
  final dynamic icon;
  final dynamic label;
  final String hint;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
        child: TextField(
          controller: controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.fromLTRB(20, 10, 20, 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
              borderSide: const BorderSide(
                color: Colors.black54,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
              borderSide: const BorderSide(
                color: Colors.black54,
              ),
            ),
            prefixIcon: icon != null ? Icon(icon) : null,
            labelText: label != null ? label : '',
            hintText: hint,
          ),
        ),
      );

  }
}
