import 'package:flutter/material.dart';

class CustomerEntryDialog extends StatefulWidget {
  @override
  _CustomerEntryDialogState createState() => _CustomerEntryDialogState();
}

class _CustomerEntryDialogState extends State<CustomerEntryDialog> {
  final TextEditingController _customerCodeController = TextEditingController(text: "004");
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _vatRegController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _contactPersonController = TextEditingController();
  final TextEditingController _faxController = TextEditingController();
  final TextEditingController _idCardController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _remarksController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  final TextEditingController _openingBalanceController = TextEditingController();
  final TextEditingController _currentBalanceController = TextEditingController();
  final TextEditingController _creditLimitController = TextEditingController();

  bool _automaticCodeGeneration = false;
  String _selectedGroup = '';
  String _creditCustomer = 'Yes';
  int _click = 0;

  Widget _buildTextField(TextEditingController controller, {double? width, int maxLines = 1, bool enabled = true}) {
    return Container(
      width: width,
      height: maxLines == 1 ? 22 : null,
      child: TextField(
        controller: controller,
        enabled: enabled,
        maxLines: maxLines,
        style: TextStyle(fontSize: 11),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFF808080), width: 1),
          ),
          filled: true,
          fillColor: enabled ? Colors.white : Color(0xFFF0F0F0),
        ),
      ),
    );
  }

  Widget _buildDropdown(String value, List<String> items, Function(String?) onChanged, {double? width}) {
    return Container(
      width: width,
      height: 22,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFF808080), width: 1),
        color: Colors.white,
      ),
      child: DropdownButton<String>(
        value: value.isEmpty ? null : value,
        isExpanded: true,
        underline: Container(),
        style: TextStyle(fontSize: 11, color: Colors.black),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text(item),
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 800,
        height: 750,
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
                    'Customer Entry',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'P.O BOX:00538',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'No',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  SizedBox(width: 8),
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

            // Tab bar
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
                      'Customer',
                      style: TextStyle(fontSize: 10, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),

            // Action buttons row
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.12,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade300,
                  width: 1.0,
                ),
                color: Colors.white,
                borderRadius: BorderRadius.circular(0),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      // Clear all fields for new customer
                      _customerNameController.clear();
                      _vatRegController.clear();
                      _mobileController.clear();
                      _phoneController.clear();
                      _contactPersonController.clear();
                      _faxController.clear();
                      _idCardController.clear();
                      _emailController.clear();
                      _websiteController.clear();
                      _addressController.clear();
                      _remarksController.clear();
                      _discountController.clear();
                      _openingBalanceController.clear();
                      _currentBalanceController.clear();
                      _creditLimitController.clear();
                      setState(() {
                        _automaticCodeGeneration = false;
                        _selectedGroup = '';
                        _creditCustomer = 'Yes';
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Image.asset('assets/images/d2.png'),
                          const Text("New\nCustomer",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      // Save customer logic
                      print('Customer saved');
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Image.asset('assets/images/d3.png'),
                          const Text("Save",
                              style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      // Remove customer logic
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Image.asset('assets/images/d4.png'),
                          const Text("Remove\nCustomer",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Image.asset('assets/images/d8.png'),
                          const Text("Close",
                              style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Subtitle
            Container(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Text(
                'Customer',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),

            // Form content
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Customer Code row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Customer Code:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 80,
                            child: _buildTextField(_customerCodeController, enabled: !_automaticCodeGeneration),
                          ),
                          SizedBox(width: 16),
                          Row(
                            children: [
                              Checkbox(
                                value: _automaticCodeGeneration,
                                onChanged: (value) {
                                  setState(() {
                                    _automaticCodeGeneration = value ?? false;
                                  });
                                },
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              Text('Automatic Code Generation', style: TextStyle(fontSize: 11)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Customer Name
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Customer Name:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_customerNameController)),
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
                        ],
                      ),
                      SizedBox(height: 12),

                      // Mobile and Phone row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Mobile:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 200,
                            child: _buildTextField(_mobileController),
                          ),
                          SizedBox(width: 16),
                          Container(
                            width: 60,
                            child: Text('Phone:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_phoneController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Contact Person and Fax row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Contact Person:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 200,
                            child: _buildTextField(_contactPersonController),
                          ),
                          SizedBox(width: 16),
                          Container(
                            width: 60,
                            child: Text('Fax:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_faxController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // ID Card No. and E-mail row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('ID Card No.:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 200,
                            child: _buildTextField(_idCardController),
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

                      // Address
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 100,
                            child: Text('Address:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_addressController, maxLines: 3)),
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
                      SizedBox(height: 12),

                      // Group and Discount row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Group:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 200,
                            child: _buildDropdown(_selectedGroup, ['Group 1', 'Group 2', 'Group 3'], (value) {
                              setState(() {
                                _selectedGroup = value ?? '';
                              });
                            }),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 24,
                            height: 22,
                            decoration: BoxDecoration(
                              color: Color(0xFF90EE90),
                              border: Border.all(color: Color(0xFF808080)),
                            ),
                            child: Icon(Icons.add, size: 12),
                          ),
                          SizedBox(width: 16),
                          Container(
                            width: 80,
                            child: Text('Discount %:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_discountController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Credit Customer and Opening Balance row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Credit Customer:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 80,
                            child: _buildDropdown(_creditCustomer, ['Yes', 'No'], (value) {
                              setState(() {
                                _creditCustomer = value ?? 'Yes';
                              });
                            }),
                          ),
                          SizedBox(width: 32),
                          Container(
                            width: 100,
                            child: Text('Opening Balance:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_openingBalanceController)),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Current Balance and Credit Limit row
                      Row(
                        children: [
                          Container(
                            width: 100,
                            child: Text('Current Balance:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 200,
                            child: _buildTextField(_currentBalanceController, enabled: false),
                          ),
                          SizedBox(width: 16),
                          Container(
                            width: 80,
                            child: Text('Credit Limit:', style: TextStyle(fontSize: 11)),
                          ),
                          SizedBox(width: 8),
                          Expanded(child: _buildTextField(_creditLimitController)),
                        ],
                      ),
                      SizedBox(height: 20),

                      // Barcode row
                      Row(
                        children: [
                          Container(
                            height: 22,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Barcode logic
                              },
                              icon: Icon(Icons.qr_code_scanner, size: 16, color: Colors.black),
                              label: Text(
                                'Barcode',
                                style: TextStyle(fontSize: 11, color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFF0F0F0),
                                elevation: 1,
                                side: BorderSide(color: Color(0xFF808080)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              ),
                            ),
                          ),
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
    _customerCodeController.dispose();
    _customerNameController.dispose();
    _vatRegController.dispose();
    _mobileController.dispose();
    _phoneController.dispose();
    _contactPersonController.dispose();
    _faxController.dispose();
    _idCardController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    _addressController.dispose();
    _remarksController.dispose();
    _discountController.dispose();
    _openingBalanceController.dispose();
    _currentBalanceController.dispose();
    _creditLimitController.dispose();
    super.dispose();
  }
}

// Usage function
Future<void> showCustomerEntryDialog(BuildContext context) async {
  return await showDialog(
    context: context,
    builder: (BuildContext context) {
      return CustomerEntryDialog();
    },
  );
}