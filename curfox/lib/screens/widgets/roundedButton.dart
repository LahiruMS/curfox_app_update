import 'package:flutter/material.dart';

class RoundedButton extends StatefulWidget {
  const RoundedButton({Key? key, required this.text, required this.buttonColor, required this.onPressed, this.horizontalPadding = 25}) : super(key: key);
  final String text;
  final Color buttonColor;
  final Function onPressed;
  final double horizontalPadding;

  @override
  _RoundedButtonState createState() => _RoundedButtonState();
}

class _RoundedButtonState extends State<RoundedButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
      child: GestureDetector(
        onTap: () {
          widget.onPressed();
        },
        child: Container(
          decoration: BoxDecoration(
            color: widget.buttonColor,
            borderRadius: BorderRadius.all(Radius.circular(25)),
            boxShadow: [
              BoxShadow(
                color: widget.buttonColor.withOpacity(0.25),
                blurRadius: 12,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(widget.horizontalPadding, 13, widget.horizontalPadding, 13),
            child: Text(
              widget.text,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 15),
            ),
          ),
        ),
      ),
    );
  }
}
