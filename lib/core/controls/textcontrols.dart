import 'package:flutter/material.dart';

class CommonTextInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final double width;
  final double height;
  final String? Function(String?)? validator;

  const CommonTextInput({
    Key? key,
    required this.controller,
    required this.label,
    this.width = 100.0,
    this.height = 0.025,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: width,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 10.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: Container(
              height: height,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10.0, left: 6),
                child: Center(
                  child: TextFormField(
                    obscureText: (label == 'Password') ? true : false,
                    controller: controller,
                    decoration: InputDecoration(
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      errorBorder: InputBorder.none, // Remove error border

                      // hintText: hintText,
                    ),
                    style: const TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500,
                    ),
                    validator: validator,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
