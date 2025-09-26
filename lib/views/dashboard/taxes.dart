import 'package:flutter/material.dart';

class AddModifyTaxDialog extends StatefulWidget {
  final String? initialTaxName;
  final String? initialTaxPercentage;
  final String? initialRemarks;

  const AddModifyTaxDialog({
    Key? key,
    this.initialTaxName,
    this.initialTaxPercentage,
    this.initialRemarks,
  }) : super(key: key);

  @override
  _AddModifyTaxDialogState createState() => _AddModifyTaxDialogState();
}

class _AddModifyTaxDialogState extends State<AddModifyTaxDialog> {
  final TextEditingController _taxNameController = TextEditingController();
  final TextEditingController _taxPercentageController = TextEditingController();
  final TextEditingController _remarksController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Set initial values if provided
    if (widget.initialTaxName != null) {
      _taxNameController.text = widget.initialTaxName!;
    }
    if (widget.initialTaxPercentage != null) {
      _taxPercentageController.text = widget.initialTaxPercentage!;
    }
    if (widget.initialRemarks != null) {
      _remarksController.text = widget.initialRemarks!;
    }
  }

  Widget _buildTextField(TextEditingController controller, {int maxLines = 1, double? width}) {
    return Container(
      width: width,
      height: maxLines == 1 ? 22 : 80,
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

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 400,
        height: 300,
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
                color: Colors.grey.shade200,
              ),
              child: Row(
                children: [
                  SizedBox(width: 8),
                  Icon(
                    Icons.edit_document,
                    size: 16,
                    color: Colors.black54,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Add/Modify Tax',
                    style: TextStyle(
                      color: Colors.black,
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
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                      ),
                      child: Center(
                        child: Text(
                          '×',
                          style: TextStyle(
                            color: Colors.black,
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

            // Content area
            Expanded(
              child: Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tax Name row
                    Row(
                      children: [
                        Container(
                          width: 80,
                          child: Text(
                            'Tax Name:',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _buildTextField(_taxNameController),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Tax % row
                    Row(
                      children: [
                        Container(
                          width: 80,
                          child: Text(
                            'Tax %:',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 100,
                          child: _buildTextField(_taxPercentageController),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Remarks row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 80,
                          child: Text(
                            'Remarks:',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _buildTextField(_remarksController, maxLines: 4),
                        ),
                      ],
                    ),

                    Spacer(),
                  ],
                ),
              ),
            ),

            // Bottom button area
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: Color(0xFFE8E8E8),
                border: Border(
                  top: BorderSide(color: Color(0xFF808080)),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Save button
                  Container(
                    height: 28,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Save logic here
                        String taxName = _taxNameController.text.trim();
                        String taxPercentage = _taxPercentageController.text.trim();
                        String remarks = _remarksController.text.trim();

                        if (taxName.isNotEmpty && taxPercentage.isNotEmpty) {
                          print('Tax saved: $taxName, $taxPercentage%, $remarks');
                          Navigator.of(context).pop({
                            'taxName': taxName,
                            'taxPercentage': taxPercentage,
                            'remarks': remarks,
                          });
                        } else {
                          // Show validation message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please enter tax name and percentage'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      icon: Icon(
                        Icons.save,
                        size: 16,
                        color: Colors.black,
                      ),
                      label: Text(
                        'Save',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFF0F0F0),
                        elevation: 1,
                        side: BorderSide(color: Color(0xFF808080)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),

                  // Close button
                  Container(
                    height: 28,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: Icon(
                        Icons.close,
                        size: 16,
                        color: Colors.white,
                      ),
                      label: Text(
                        'Close',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFD2691E),
                        elevation: 1,
                        side: BorderSide(color: Color(0xFF808080)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _taxNameController.dispose();
    _taxPercentageController.dispose();
    _remarksController.dispose();
    super.dispose();
  }
}

// Usage function
Future<Map<String, String>?> showAddModifyTaxDialog(
    BuildContext context, {
      String? initialTaxName,
      String? initialTaxPercentage,
      String? initialRemarks,
    }) async {
  return await showDialog<Map<String, String>>(
    context: context,
    builder: (BuildContext context) {
      return AddModifyTaxDialog(
        initialTaxName: initialTaxName,
        initialTaxPercentage: initialTaxPercentage,
        initialRemarks: initialRemarks,
      );
    },
  );
}