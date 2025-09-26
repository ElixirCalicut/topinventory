import 'dart:io';

import 'package:flutter/material.dart';
import 'package:topinv/views/dashboard/hoverscreen.dart';
import 'package:topinv/views/dashboard/menubuttonscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Color _containerColor = Color(0xFF3F0404);


  @override
  void initState() {
    // TODO: implement initState

    super.initState();

    //getSecureLoginDetails();


    // _load();

    // addPrintersToConfiguration();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF600404),
      body: Column(
        children: [

        // In your Column, place this Container above the order widgets
        Container(
        height: 56,
        width: double.infinity,
        color: Colors.black,
       // padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // LEFT: company name
            const Text(
              'Elixir Technologies',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(), // pushes the rest to the right

            // RIGHT: user & sale date
            const Text(
              'User: newuser  |  SaleDate: 13/2/2025',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(width: 8),

            // Action icons
            _ToolbarButton('assets/images/minus.png', onTap: () {}),
            _ToolbarButton('assets/images/img2.png', onTap: () {}),
          ],
        ),
      ),


      Expanded(
        child: Row(
              children: [

                Expanded(
                  flex: 3, // 70% of available space
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Spacer(),
                      Container(
                        // color: Colors.blue,
                        child: Center(
                          child: Image.asset(
                            'assets/images/logo3.png',
                            // width: 400,
                            // height: 400,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 183.0),
                        child: Container(
                          // color: Colors.blue,
                          child: Center(
                            child: Text(
                              'Powered By',
                              style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                              // width: 400,
                              // height: 400,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 220.0),
                        child: Container(
                          // color: Colors.blue,
                          child: Center(
                            child: Text(
                              'Elixir Technologies',
                              style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                              // width: 400,
                              // height: 400,
                            ),
                          ),
                        ),
                      ),
                      Spacer(),

                      SizedBox(height:10),

                    ],
                  ),
                ),
                Expanded(
                  flex: 1, // 30% of available space
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 0.5,
                      ),
                    ),
                    // color: Colors.red,
                    child: Center(
                      child: Column(
                        children: [

                          MenuButton(value: 'Sales'),
                          Container(
                              height: MediaQuery.sizeOf(context).height * 0.066,
                              decoration: BoxDecoration(
                                color: Colors.black,

                                // borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Text('Transactions',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 24)),
                                  ],
                                ),
                              )),
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Container(
                                height: 250,
                                decoration: BoxDecoration(),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        MenuButton(value: 'Receipts'),
                                        MenuButton(value: 'Sale Status'),
                                        MenuButton(value: 'Customers'),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        MenuButton(value: 'Cash Drawer'),
                                        MenuButton(value: 'Calculator'),
                                        MenuButton(value: 'Reports'),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        MenuButton(value: 'Back Office'),
                                        MenuButton(value: 'Counter History'),
                                        MenuButton(value: 'Customer Receipts'),
                                      ],
                                    )
                                  ],
                                )),
                          ),
                          SizedBox(
                            height: (Platform.isWindows)
                                ? MediaQuery.sizeOf(context).height * 0.2
                                : MediaQuery.sizeOf(context).height * 0.05,
                          ),
                          Container(
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.black,

                                // borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Text('Operations',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 24)),
                                    Spacer(),
                                    Container(
                                      height: 60,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2.0,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.settings,
                                        size: 24.0,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Container(
                                height: (Platform.isWindows) ? 100 : 90,
                                decoration: BoxDecoration(),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        MenuButton(value: 'Open Counter'),
                                        MenuButton(value: 'Close Counter'),
                                        MenuButton(value: 'Logout'),
                                      ],
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
      ),
        ],
      ),
    );
  }
  // small helper for the toolbar buttons
  Widget _ToolbarButton(String asset, {required VoidCallback onTap}) {
    return Container(
      height: 58,
      width: 55,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [
            Color.fromRGBO(214, 232, 254, 1.0),
            Color.fromRGBO(186, 213, 252, 1.0),
          ],
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Center(child: Image.asset(asset, width: 24, height: 24)),
      ),
    );
  }

  Widget _buildButton(String value) {
    return Padding(
      padding: const EdgeInsets.all(0.8),
      child: Container(
        decoration: BoxDecoration(
          color: _containerColor,
          border: Border.all(
            color: Colors.white,
            width: 1.0,
          ),
        ),
        width:
        (value == 'Sale') ? 470 : MediaQuery.sizeOf(context).width * 0.08,
        height:
        (value == 'Sale') ? MediaQuery.sizeOf(context).height * 0.15 : 80.0,
        child: MaterialButton(
          onPressed: () {
            if (value == 'Back Office'){}

            else if (value == 'Sales Receipts') {

            } else if (value == 'Reports') {

            } else if (value == 'Sales Status') {
              _showSalesStatusModal(context);
            } else if (value == 'Customer') {

            } else if (value == 'Credit Collections') {

            }
          },
          child: Center(
              child: Text(value,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: (value == 'Sale') ? 24 : 16.0,
                      color: Colors.white))),
        ),
      ),
    );
  }

  _showReportsModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.7,
            width: MediaQuery.sizeOf(context).width * 0.3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  backgroundColor: const Color.fromRGBO(
                      33, 55, 70, 1.0), // Set the background color here
                  title: const Text(
                    'Reports',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Date:',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              height: 30,
                              width: 120,
                              child: TextFormField(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  // hintText: 'Select a date',
                                ),
                                onTap: () async {
                                  FocusScope.of(context)
                                      .requestFocus(new FocusNode());
                                  DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime(2100),
                                  );

                                  // if (pickedDate != null) {
                                  //   setState(() {
                                  //     selectedDate = pickedDate;
                                  //   });
                                  // }
                                },
                                // controller: TextEditingController(
                                //   text: selectedDate != null ? selectedDate.toString() : '',
                                // ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(4),
                                color: Colors.grey[200],
                              ),
                              child: TextButton(
                                onPressed: () {
                                  // Add code for button 1
                                },
                                child: Text('X-Report',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black)),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(4),
                                color: Colors.grey[200],
                              ),
                              child: TextButton(
                                onPressed: () {
                                  // Add code for button 1
                                },
                                child: Text('Z-Report',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(4),
                                color: Colors.grey[200],
                              ),
                              child: TextButton(
                                onPressed: () {
                                  // Add code for button 1

                                },
                                child: Text('Credit Colllections',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black)),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(4),
                                color: Colors.grey[200],
                              ),
                              child: TextButton(
                                onPressed: () {

                                  // Add code for button 1
                                },
                                child: Text('Credit Sales',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(4),
                                color: Colors.grey[200],
                              ),
                              child: TextButton(
                                onPressed: () {
                                  // Add code for button 1
                                },
                                child: Text('Email Closing Report',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          SizedBox(height: 20),
                          Expanded(
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(4),
                                color: Colors.purple,
                              ),
                              child: TextButton(
                                onPressed: () {
                                  // Add code for button 1
                                },
                                child: Text('Close',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showSalesStatusModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.8,
            width: MediaQuery.sizeOf(context).width * 0.5,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  backgroundColor: const Color.fromRGBO(
                      33, 55, 70, 1.0), // Set the background color here
                  title: const Text(
                    'Sales Status',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
                Row(
                  children: [
                    _buildFirstColumn(),
                    _buildSecondColumn(),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFirstColumn() {
    return Column(
      children: [],
    );
  }

  Widget _buildSecondColumn() {
    return Column(
      children: [],
    );
  }
  late int difference;


}