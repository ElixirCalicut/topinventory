import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyHoverButton extends StatefulWidget {
  final String value;

  const MyHoverButton({Key? key, required this.value}) : super(key: key);

  @override
  State<MyHoverButton> createState() => _MyHoverButtonState();
}

class _MyHoverButtonState extends State<MyHoverButton> {
  Color _buttonColor = Color(0xFF3F0404); // Initial color of the button
  List<TableRow> tableRows = [];
  // Define at the top (inside a class or globally)
  List<Color> salesGradientColors = const [
    Color(0xFFD7E5F7),
    Color(0xFFB1C1D7),
  ];
// Define at the top (inside a class or globally)
  List<Color> salesGradientColors1 = const [
    Color(0xFF706F6F),
    Color(0xFF3D3E3F),
  ];

  @override
  Widget build(BuildContext context) {
    // Adding dynamic rows based on groupedItems

    return MouseRegion(
      onEnter: (_) {
        setState(() {
          if(widget.value == 'Open Counter' ||
              widget.value == 'Close Counter' ||
              widget.value == 'Logout') {
            _buttonColor =
                Color(0xFFAD2020);
          }// Color when the container is pressed
          else{
            salesGradientColors= [
              Color(0xFFFFF3C0), // light yellow (top)
              Color(0xFFF6D976), // darker yellow (bottom)
              Color(0xFFFFF3C0),
            ];
            salesGradientColors1= [
              Color(0xFFFFF3C0), // light yellow (top)
              Color(0xFFF6D976), // darker yellow (bottom)
              Color(0xFFFFF3C0),
            ];
          }
          // _buttonColor =
          //     Color(0xFF540606); // Color when the mouse hovers over the button
        });
      },
      onExit: (_) {
        setState(() {
          _buttonColor =
              Color(0xFF3F0404); // Color when the mouse leaves the button
        });
      },
      child: GestureDetector(
        onTap: () async {
          setState(() {
             if(widget.value == 'Open Counter' ||
                widget.value == 'Close Counter' ||
                widget.value == 'Logout') {
              _buttonColor =
                  Color(0xFFAD2020);
            }// Color when the container is pressed
            else{
              salesGradientColors= [
                Color(0xFFFFF3C0), // light yellow (top)
                Color(0xFFF6D976), // darker yellow (bottom)
            Color(0xFFFFF3C0),
              ];
              salesGradientColors1= [
                Color(0xFFFFF3C0), // light yellow (top)
                Color(0xFFF6D976), // darker yellow (bottom)
                Color(0xFFFFF3C0),
              ];
             }
          });

          // Place any other logic you want to execute on the container press here

          Future.delayed(Duration(milliseconds: 2000), () {
            setState(() {
              _buttonColor =
                  Color(0xFF3F0404); // Reset the container color after a delay
            });
          });
          if (widget.value == 'Back Office') {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //       builder: (context) => const BackOfficeScreen()),
            // );
          } else if (widget.value == 'Windows Keyboard') {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (context) => const PrinterScreen()),
            // );
          } else if (widget.value == 'Sale') {
            var newData;
            try {} catch (e) {
              // Default value if the file is not found or there is an error

              // Return a default value in case of an error
            }
          } else if (widget.value == 'Sales Receipts') {
          } else if (widget.value == 'Reports') {
          } else if (widget.value == 'Sales Status') {
            // _showSalesStatusModal(context);
          } else if (widget.value == 'Customer') {
          } else if (widget.value == 'Credit Collections') {
          } else if (widget.value == 'Day Start') {
            try {
              String? enteredBy = '';
            } catch (e) {
              // Default value if the file is not found or there is an error

              // Return a default value in case of an error
            }
          } else if (widget.value == 'Day Close') {
            try {
              var newData;

              var flag1 = false;
            } catch (e) {
              // Default value if the file is not found or there is an error

              // Return a default value in case of an error
            }
            //_showPasswordModal(context);
          } else if (widget.value == 'Windows Keyboard') {
          } else if (widget.value == 'Logout') {}
        },
        child: Padding(
          padding: const EdgeInsets.all(0.8),
          child: Container(
            decoration: BoxDecoration(
              gradient: (widget.value == 'Sales')
                  ?  LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: salesGradientColors,
                    )
                  : (widget.value == 'Open Counter' ||
                          widget.value == 'Close Counter' ||
                          widget.value == 'Logout')
                      ? null
                      :  LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: salesGradientColors1),
              color: (widget.value == 'Sales') ? null : _buttonColor,
              border: Border.all(
                color: Colors.white,
                width: 1.0,
              ),
            ),
            width: (widget.value == 'Sales')
                ? 470
                : MediaQuery.sizeOf(context).width * 0.078,
            height: (widget.value == 'Sales')
                ? MediaQuery.sizeOf(context).height * 0.15
                : 80.0,
            child: Center(
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Centered text (always centered)
                    Text(
                      widget.value,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: (widget.value == 'Sales') ? 36 : 16.0,
                        fontWeight: (widget.value == 'Sales')
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: (widget.value == 'Sales')
                            ? const Color(0xFF5B5A5A)
                            : Colors.white,
                      ),
                    ),

                    // Left icon (only for Sales)
                    if (widget.value == 'Sales')
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              left: 25.0), // adjust as needed
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            size: 45,
                            color: const Color(0xFF5B5A5A),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
