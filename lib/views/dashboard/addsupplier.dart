import 'package:flutter/material.dart';

class SupplierEntryDialog extends StatefulWidget {
  @override
  _SupplierEntryDialogState createState() => _SupplierEntryDialogState();
}

class _SupplierEntryDialogState extends State<SupplierEntryDialog> {
  final TextEditingController _supplierNameController = TextEditingController();
  final TextEditingController _contactPersonController = TextEditingController();
  final TextEditingController _vatRegController = TextEditingController();
  final TextEditingController _phone1Controller = TextEditingController();
  final TextEditingController _phone2Controller = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _faxController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _openingBalanceController = TextEditingController();
  final TextEditingController _currentBalanceController = TextEditingController();
  final TextEditingController _remarksController = TextEditingController();

  bool _vatApplicable = false;

  Widget _buildTextField(TextEditingController controller, {double? width, int maxLines = 1}) {
    return Container(
      width: width,
      height: maxLines == 1 ? 22 : null,
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: TextStyle(fontSize: 11),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFF808080), width: 1),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    Color? backgroundColor,
    Color? iconColor,
    Color? textColor,
  }) {
    return Container(
      width: 70,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor ?? Color(0xFFF0F0F0),
                elevation: 1,
                side: BorderSide(color: Color(0xFF808080)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                padding: EdgeInsets.zero,
              ),
              child: Icon(
                icon,
                size: 24,
                color: iconColor ?? Colors.black,
              ),
            ),
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: textColor ?? Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 800,
        height: 600,
        decoration: BoxDecoration(
          color: Color(0xFFF0F0F0),
          border: Border.all(color: Color(0xFF808080), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(2, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Column(
          children: [
            // Title bar
            Container(
              height: 28,
              decoration: BoxDecoration(
                color: Color(0xFF4A90E2),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
                ),
              ),
              child: Row(
                children: [
                  SizedBox(width: 8),
                  Icon(Icons.person_add, size: 16, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Supplier Entry',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 18,
                      height: 18,
                      margin: EdgeInsets.only(right: 4),
                      child: Center(
                        child: Text(
                          '×',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Container(
              height: 25,
              decoration: BoxDecoration(
                color: Color(0xFFE8E8E8),
                border: Border(bottom: BorderSide(color: Color(0xFF808080))),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        right: BorderSide(color: Color(0xFF808080)),
                        bottom: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                    child: Text(
                      'Supplier',
                      style: TextStyle(fontSize: 10, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height *
                    0.12,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors
                        .grey.shade300, // Border color
                    width: 1.0, // Border width
                  ),
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(0),
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {

                      },
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset(
                                'assets/images/d2.png'),
                            const Text("New\nSupplier",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight:
                                    FontWeight.w500)),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {

                      },
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset(
                                'assets/images/d3.png'),
                            const Text("Save",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight:
                                    FontWeight.w500)),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {

                      },
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset(
                                'assets/images/d4.png'),
                            const Text("Remove\nSupplier",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight:
                                    FontWeight.w500)),
                            SizedBox(height: 12),
                            Row(children: [
                              Text("Supplier",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight:
                                      FontWeight.w600,
                                      color: Colors
                                          .grey.shade800)),
                          // Image.asset(
                          //         'assets/images/icon.png'),
                            ]),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width:
                      1.0, // Adjust the width as needed
                      height:
                      90.0, // Adjust the height as needed
                      color: Colors.blue[900],
                    ),
                    InkWell(
                      onTap: () {

                      },
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset(
                                'assets/images/d5.png'),
                            const Text("Document",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight:
                                    FontWeight.w500)),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width:
                      1.0, // Adjust the width as needed
                      height:
                     60.0, // Adjust the height as needed
                      color: Colors.blueGrey,
                    ),

                    InkWell(
                      onTap: () {

                        Navigator.of(context)
                            .pop(); // then close the dialog
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset(
                                'assets/images/d8.png'),
                            const Text(
                              "Close",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  "Close",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                    FontWeight.w600,
                                    color: Colors
                                        .grey.shade800,
                                  ),
                                ),
                                // Image.asset(
                                //     'assets/images/icon.png'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width:
                      1.0, // Adjust the width as needed
                      height:
                      90.0, // Adjust the height as needed
                      color: Colors.blue[900],
                    )
                  ],
                )),

            // Action buttons row
            // Container(
            //   width: MediaQuery.of(context).size.width,
            //   height: MediaQuery.of(context).size.height * 0.15,
            //   decoration: BoxDecoration(
            //     border: Border.all(
            //       color: Colors.grey.shade300,
            //       width: 1.0,
            //     ),
            //     color: Colors.white,
            //     borderRadius: BorderRadius.circular(0),
            //   ),
            //   child: Row(
            //     children: [
            //       InkWell(
            //         onTap: () {
            //           // Clear all fields for new supplier
            //           _supplierNameController.clear();
            //           _contactPersonController.clear();
            //           _vatRegController.clear();
            //           _phone1Controller.clear();
            //           _phone2Controller.clear();
            //           _mobileController.clear();
            //           _faxController.clear();
            //           _emailController.clear();
            //           _websiteController.clear();
            //           _addressController.clear();
            //           _openingBalanceController.clear();
            //           _currentBalanceController.clear();
            //           _remarksController.clear();
            //           setState(() {
            //             _vatApplicable = false;
            //           });
            //         },
            //         child: Container(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Column(
            //             children: [
            //               Icon(Icons.add, size: 24, color: Colors.green),
            //               const Text("New",
            //                   style: TextStyle(
            //                       fontSize: 12, fontWeight: FontWeight.w500)),
            //             ],
            //           ),
            //         ),
            //       ),
            //       InkWell(
            //         onTap: () {
            //           // Save supplier logic
            //           print('Supplier saved');
            //         },
            //         child: Container(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Column(
            //             children: [
            //               Icon(Icons.save, size: 24, color: Colors.blue),
            //               const Text("Save",
            //                   style: TextStyle(
            //                       fontSize: 12, fontWeight: FontWeight.w500)),
            //             ],
            //           ),
            //         ),
            //       ),
            //       InkWell(
            //         onTap: () {
            //           // Remove supplier logic
            //         },
            //         child: Container(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Column(
            //             children: [
            //               Icon(Icons.delete, size: 24, color: Colors.red),
            //               const Text("Remove",
            //                   style: TextStyle(
            //                       fontSize: 12, fontWeight: FontWeight.w500)),
            //               SizedBox(height: 12),
            //               Row(children: [
            //                 Text("Supplier",
            //                     style: TextStyle(
            //                         fontSize: 14,
            //                         fontWeight: FontWeight.w600,
            //                         color: Colors.grey.shade800)),
            //               ]),
            //             ],
            //           ),
            //         ),
            //       ),
            //       Container(
            //         padding: const EdgeInsets.only(top: 10.0),
            //         width: 1.0,
            //         height: 60,
            //         color: Colors.blueGrey,
            //       ),
            //       InkWell(
            //         onTap: () {
            //           // Search logic
            //         },
            //         child: Container(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Column(
            //             children: [
            //               Icon(Icons.search, size: 24, color: Colors.blue),
            //               const Text("Search",
            //                   style: TextStyle(
            //                       fontSize: 12, fontWeight: FontWeight.w500)),
            //             ],
            //           ),
            //         ),
            //       ),
            //       Container(
            //         width: 1.0,
            //         height: 90.0,
            //         color: Colors.blue[900],
            //       ),
            //       InkWell(
            //         onTap: () {
            //           // Refresh logic
            //         },
            //         child: Container(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Column(
            //             children: [
            //               Icon(Icons.refresh, size: 24, color: Colors.green),
            //               const Text("Refresh",
            //                   style: TextStyle(
            //                       fontSize: 12, fontWeight: FontWeight.w500)),
            //               SizedBox(height: 14),
            //               Row(children: [
            //                 Text("Refresh",
            //                     style: TextStyle(
            //                         fontSize: 14,
            //                         fontWeight: FontWeight.w600,
            //                         color: Colors.grey.shade800)),
            //               ]),
            //             ],
            //           ),
            //         ),
            //       ),
            //       Container(
            //         width: 1.0,
            //         height: 90.0,
            //         color: Colors.blue[900],
            //       ),
            //       InkWell(
            //         onTap: () {
            //           Navigator.of(context).pop();
            //         },
            //         child: Container(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Column(
            //             children: [
            //               Icon(Icons.close, size: 24, color: Colors.red),
            //               const Text(
            //                 "Close",
            //                 style: TextStyle(
            //                   fontSize: 12,
            //                   fontWeight: FontWeight.w500,
            //                 ),
            //               ),
            //               const SizedBox(height: 8),
            //               Row(
            //                 children: [
            //                   Text(
            //                     "Close",
            //                     style: TextStyle(
            //                       fontSize: 14,
            //                       fontWeight: FontWeight.w600,
            //                       color: Colors.grey.shade800,
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //       Container(
            //         width: 1.0,
            //         height: 90.0,
            //         color: Colors.blue[900],
            //       )
            //     ],
            //   ),
            // ),

            // Form content
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Supplier Name
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Supplier Name:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_supplierNameController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Contact Person
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Contact Person:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_contactPersonController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // VAT Reg. No.
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('VAT Reg. No.:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_vatRegController)),
                          SizedBox(width: 8),
                          Row(
                            children: [
                              Checkbox(
                                value: _vatApplicable,
                                onChanged: (value) {
                                  setState(() {
                                    _vatApplicable = value ?? false;
                                  });
                                },
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              Text('VAT Applicable', style: TextStyle(fontSize: 11)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Phone numbers row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Phone 1:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 150,
                            child: _buildTextField(_phone1Controller),
                          ),
                          SizedBox(width: 16),
                          Container(
                            width: 60,
                            child: Text('Phone 2:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 150,
                            child: _buildTextField(_phone2Controller),
                          ),
                          SizedBox(width: 16),
                          Container(
                            width: 50,
                            child: Text('Mobile:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_mobileController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Fax and Email row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Fax:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 150,
                            child: _buildTextField(_faxController),
                          ),
                          SizedBox(width: 16),
                          Container(
                            width: 60,
                            child: Text('E-mail:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_emailController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Website
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Website:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_websiteController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Address and Balance section
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Address column
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Address:', style: TextStyle(fontSize: 11)),
                                SizedBox(height: 4),
                                _buildTextField(_addressController, maxLines: 4),
                              ],
                            ),
                          ),
                          SizedBox(width: 16),

                          // Balance column
                          Expanded(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 100,
                                      child: Text('Opening Balance:', style: TextStyle(fontSize: 11)),
                                    ),
                                    SizedBox(width: 8),
                                    Expanded(child: _buildTextField(_openingBalanceController)),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Row(
                                  children: [
                                    Container(
                                      width: 100,
                                      child: Text('Current Balance:', style: TextStyle(fontSize: 11)),
                                    ),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: Container(
                                        height: 22,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFF0F0F0),
                                          border: Border.all(color: Color(0xFF808080)),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: TextField(
                                                controller: _currentBalanceController,
                                                enabled: false,
                                                style: TextStyle(fontSize: 11),
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: 24,
                                              height: 22,
                                              decoration: BoxDecoration(
                                                color: Color(0xFF90EE90),
                                                border: Border(left: BorderSide(color: Color(0xFF808080))),
                                              ),
                                              child: Icon(Icons.calculate, size: 12),
                                            ),
                                          ],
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
                      SizedBox(height: 12),

                      // Remarks
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Remarks:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_remarksController)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _supplierNameController.dispose();
    _contactPersonController.dispose();
    _vatRegController.dispose();
    _phone1Controller.dispose();
    _phone2Controller.dispose();
    _mobileController.dispose();
    _faxController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    _addressController.dispose();
    _openingBalanceController.dispose();
    _currentBalanceController.dispose();
    _remarksController.dispose();
    super.dispose();
  }
}

// Usage function
Future<void> showSupplierEntryDialog(BuildContext context) async {
  return await showDialog(
    context: context,
    builder: (BuildContext context) {
      return SupplierEntryDialog();
    },
  );
}