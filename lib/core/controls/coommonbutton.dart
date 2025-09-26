import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  final VoidCallback onPressed; // Change the type to VoidCallback
  final String text;
  final Color buttonColor;
  final Color borderColor;
  final double height;
  final double width;

  CommonButton({
    required this.onPressed,
    required this.text,
    required this.buttonColor,
    required this.borderColor,
    this.width = 100.0,
    this.height = 0.025,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          color: buttonColor,
        ),
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              color: Colors.black,
              fontSize: 10.0,
            ),
          ),
        ),
      ),
    );
  }
}
