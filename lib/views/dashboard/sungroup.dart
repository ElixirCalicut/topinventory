import 'package:flutter/material.dart';

class SubGroupDialog extends StatefulWidget {
  @override
  _SubGroupDialogState createState() => _SubGroupDialogState();
}

class _SubGroupDialogState extends State<SubGroupDialog> {
  String _selectedMainGroup = 'BAKER';
  List<Map<String, String>> _subGroups = [
    // Sample data - replace with your actual data
  ];

  final List<String> _mainGroups = ['BAKER', 'FOOD', 'BEVERAGE', 'OTHER'];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 520,
        height: 480,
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
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title bar
            Container(
              height: 28,
              decoration: BoxDecoration(
                // gradient: LinearGradient(
                //   begin: Alignment.topCenter,
                //   end: Alignment.bottomCenter,
                //   colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
                // ),
                color:Colors.white,
              ),
              child: Row(
                children: [
                  SizedBox(width: 8),
                  Icon(
                    Icons.folder_open,
                    size: 16,
                    color: Colors.white,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Add/Modify SubGroup',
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
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                      ),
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
            // Content area
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Main Group dropdown
                    Row(
                      children: [
                        Container(
                          width: 80,
                          child: Text(
                            'Main Group:',
                            style: TextStyle(fontSize: 11,fontWeight: FontWeight.w500),
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 200,
                          height: 22,
                          decoration: BoxDecoration(
                            border: Border.all(color: Color(0xFF808080)),
                            color: Colors.grey.shade300,
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedMainGroup,
                              onChanged: (String? newValue) {
                                setState(() {
                                  _selectedMainGroup = newValue!;
                                });
                              },
                              items: _mainGroups.map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 4),
                                    child: Text(
                                      value,
                                      style: TextStyle(fontSize: 11),
                                    ),
                                  ),
                                );
                              }).toList(),
                              icon: Container(
                                margin: EdgeInsets.only(right: 4),
                                child: Icon(
                                  Icons.arrow_drop_down,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    // Main Group label
                    Text(
                      'Main Group : $_selectedMainGroup',
                      style: TextStyle(fontSize: 11,fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    // Data grid/table
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Color(0xFF808080)),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            // Header row
                            Container(
                              height: 25,
                              decoration: BoxDecoration(
                                color: Color(0xFFE8E8E8),
                                border: Border(
                                  bottom: BorderSide(color: Color(0xFF808080)),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.only(left: 4),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'SubGroup Name',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 1,
                                    height: 25,
                                    color: Color(0xFF808080),
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.only(left: 4),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Arabic',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Data rows area
                            Expanded(
                              child: Container(
                                color: Color(0xFFA0A0A0), // Gray area for data
                                child: _subGroups.isEmpty
                                    ? Center(
                                  child: Text(
                                    'No SubGroups',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                    ),
                                  ),
                                )
                                    : ListView.builder(
                                  itemCount: _subGroups.length,
                                  itemBuilder: (context, index) {
                                    return Container(
                                      height: 20,
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            color: Color(0xFF808080),
                                            width: 0.5,
                                          ),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Container(
                                              padding: EdgeInsets.only(left: 4),
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                _subGroups[index]['name'] ?? '',
                                                style: TextStyle(fontSize: 10),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 1,
                                            height: 20,
                                            color: Color(0xFF808080),
                                          ),
                                          Expanded(
                                            child: Container(
                                              padding: EdgeInsets.only(left: 4),
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                _subGroups[index]['arabic'] ?? '',
                                                style: TextStyle(fontSize: 10),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
                  // Add SubGroup button
                  Container(
                    height: 28,
                    child: ElevatedButton(
                      onPressed: () {
                        _showAddSubGroupDialog();
                      },
                      child: Text(
                        'Add SubGroup',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  Colors.grey.shade200,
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
                  // Modify button
                  Container(
                    height: 28,
                    child: ElevatedButton(
                      onPressed: () {
                        // Modify logic here
                        print('Modify pressed');
                      },
                      child: Text(
                        'Modify',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  Colors.grey.shade200,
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
                  // Delete button
                  Container(
                    height: 28,
                    child: ElevatedButton(
                      onPressed: () {
                        // Delete logic here
                        print('Delete pressed');
                      },
                      child: Text(
                        'Delete',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade200,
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

  void _showAddSubGroupDialog() {
    TextEditingController nameController = TextEditingController();
    TextEditingController arabicController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add SubGroup'),
          content: Container(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'SubGroup Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: arabicController,
                  decoration: InputDecoration(
                    labelText: 'Arabic Name',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  setState(() {
                    _subGroups.add({
                      'name': nameController.text,
                      'arabic': arabicController.text,
                    });
                  });
                }
                Navigator.of(context).pop();
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }
}

// Usage function - call this to show the dialog:
void showSubGroupDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return SubGroupDialog();
    },
  );
}