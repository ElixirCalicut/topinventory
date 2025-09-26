import 'package:flutter/material.dart';

class BranchEntryDialog extends StatefulWidget {
  final String? initialBranchCode;
  final String? initialBranchName;
  final bool? initialAutoCodeGeneration;

  const BranchEntryDialog({
    Key? key,
    this.initialBranchCode,
    this.initialBranchName,
    this.initialAutoCodeGeneration,
  }) : super(key: key);

  @override
  _BranchEntryDialogState createState() => _BranchEntryDialogState();
}

class _BranchEntryDialogState extends State<BranchEntryDialog> {
  final TextEditingController _branchCodeController = TextEditingController();
  final TextEditingController _branchNameController = TextEditingController();
  bool _autoCodeGeneration = false;

  @override
  void initState() {
    super.initState();
    // Set initial values if provided
    if (widget.initialBranchCode != null) {
      _branchCodeController.text = widget.initialBranchCode!;
    }
    if (widget.initialBranchName != null) {
      _branchNameController.text = widget.initialBranchName!;
    }
    if (widget.initialAutoCodeGeneration != null) {
      _autoCodeGeneration = widget.initialAutoCodeGeneration!;
    }
  }

  Widget _buildTextField(TextEditingController controller, {double? width}) {
    return Container(
      width: width ?? 200,
      height: 22,
      child: TextField(
        controller: controller,
        enabled: controller == _branchCodeController ? !_autoCodeGeneration : true,
        style: TextStyle(fontSize: 11),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFF808080), width: 1),
          ),
          filled: true,
          fillColor: controller == _branchCodeController && _autoCodeGeneration
              ? Color(0xFFF5F5F5)
              : Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 420,
        height: 320,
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
                    Icons.account_tree,
                    size: 16,
                    color: Colors.black54,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Branch Entry',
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
                    // Branch Code row with checkbox
                    Row(
                      children: [
                        Container(
                          width: 80,
                          child: Text(
                            'Branch Code:',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        SizedBox(width: 8),
                        _buildTextField(_branchCodeController, width: 100),
                        SizedBox(width: 12),
                        Container(
                          height: 20,
                          child: Row(
                            children: [
                              SizedBox(
                                width: 16,
                                height: 16,
                                child: Checkbox(
                                  value: _autoCodeGeneration,
                                  onChanged: (bool? value) {
                                    setState(() {
                                      _autoCodeGeneration = value ?? false;
                                      if (_autoCodeGeneration) {
                                        _branchCodeController.text = '001'; // Auto-generated code
                                      }
                                    });
                                  },
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity.compact,
                                  side: BorderSide(color: Color(0xFF808080), width: 1),
                                ),
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Automatic Code Generation',
                                style: TextStyle(fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Branch Name row
                    Row(
                      children: [
                        Container(
                          width: 80,
                          child: Text(
                            'Branch Name:',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _buildTextField(_branchNameController),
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
                        String branchCode = _branchCodeController.text.trim();
                        String branchName = _branchNameController.text.trim();

                        if (branchCode.isNotEmpty && branchName.isNotEmpty) {
                          print('Branch saved: $branchCode, $branchName');
                          Navigator.of(context).pop({
                            'branchCode': branchCode,
                            'branchName': branchName,
                            'autoCodeGeneration': _autoCodeGeneration,
                          });
                        } else {
                          // Show validation message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please enter branch code and name'),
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
    _branchCodeController.dispose();
    _branchNameController.dispose();
    super.dispose();
  }
}

// Usage function
Future<Map<String, dynamic>?> showBranchEntryDialog(
    BuildContext context, {
      String? initialBranchCode,
      String? initialBranchName,
      bool? initialAutoCodeGeneration,
    }) async {
  return await showDialog<Map<String, dynamic>>(
    context: context,
    builder: (BuildContext context) {
      return BranchEntryDialog(
        initialBranchCode: initialBranchCode,
        initialBranchName: initialBranchName,
        initialAutoCodeGeneration: initialAutoCodeGeneration,
      );
    },
  );
}