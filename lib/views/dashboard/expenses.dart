import 'package:flutter/material.dart';

class AddModifyExpenseTypeDialog extends StatefulWidget {
  final String? initialExpenseTypeName;
  final String? initialExpenseTypePercentage;


  const AddModifyExpenseTypeDialog({
    Key? key,
    this.initialExpenseTypeName,
    this.initialExpenseTypePercentage,

  }) : super(key: key);

  @override
  _AddModifyExpenseTypeDialogState createState() => _AddModifyExpenseTypeDialogState();
}

class _AddModifyExpenseTypeDialogState extends State<AddModifyExpenseTypeDialog> {
  final TextEditingController _expenseTypeNameController = TextEditingController();
  final TextEditingController _expenseTypePercentageController = TextEditingController();


  @override
  void initState() {
    super.initState();
    // Set initial values if provided
    if (widget.initialExpenseTypeName != null) {
      _expenseTypeNameController.text = widget.initialExpenseTypeName!;
    }
    if (widget.initialExpenseTypePercentage != null) {
      _expenseTypePercentageController.text = widget.initialExpenseTypePercentage!;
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
                    'Add/Modify Expense Type',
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
                    // Expense Type Name row
                    Row(
                      children: [
                        Container(
                          width: 100,
                          child: Text(
                            'Expense Type:',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _buildTextField(_expenseTypeNameController),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Expense Type % row
                    Row(
                      children: [
                        Container(
                          width: 100,
                          child: Text(
                            'Percentage %:',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 100,
                          child: _buildTextField(_expenseTypePercentageController),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),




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
                        String expenseTypeName = _expenseTypeNameController.text.trim();
                        String expenseTypePercentage = _expenseTypePercentageController.text.trim();


                        if (expenseTypeName.isNotEmpty && expenseTypePercentage.isNotEmpty) {

                          Navigator.of(context).pop({
                            'expenseTypeName': expenseTypeName,
                            'expenseTypePercentage': expenseTypePercentage,

                          });
                        } else {
                          // Show validation message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please enter expense type name and percentage'),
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
    _expenseTypeNameController.dispose();
    _expenseTypePercentageController.dispose();

    super.dispose();
  }
}

// Usage function
Future<Map<String, String>?> showAddModifyExpenseTypeDialog(
    BuildContext context, {
      String? initialExpenseTypeName,
      String? initialExpenseTypePercentage,

    }) async {
  return await showDialog<Map<String, String>>(
    context: context,
    builder: (BuildContext context) {
      return AddModifyExpenseTypeDialog(
        initialExpenseTypeName: initialExpenseTypeName,
        initialExpenseTypePercentage: initialExpenseTypePercentage,

      );
    },
  );
}