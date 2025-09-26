import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:topinv/views/core/db/storedprocedure.dart';
import 'package:topinv/views/dashboard/dialog.dart';

class GroupDialog extends StatefulWidget {
  final Map<String,dynamic>? group;

  const GroupDialog({Key? key, this.group}) : super(key: key);

  @override
  _GroupDialogState createState() => _GroupDialogState();
}

class _GroupDialogState extends State<GroupDialog> {
  final TextEditingController _groupCodeController = TextEditingController();
  final TextEditingController _groupNameController = TextEditingController();
  bool _automaticCodeGeneration = true;
  bool _showInPosItemSearch = true;
  final DatabaseService databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();

    // Initialize fields based on whether we're editing or creating
    if (widget.group != null) {
      // Editing existing group
      _groupCodeController.text = widget.group?['Group Code']?.toString() ?? '';
      _groupNameController.text = widget.group?['Group Name']?.toString() ?? '';
      _showInPosItemSearch = (widget.group?['flgshowinitemsearch'] ?? 1) == 1;
    } else {
      // Creating new group - set default code
      _groupCodeController.text = '052';
    }
  }

  @override
  void dispose() {
    _groupCodeController.dispose();
    _groupNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 420,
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
                color: Colors.white,
              ),
              child: Row(
                children: [
                  SizedBox(width: 8),
                  Icon(
                    Icons.folder_open,
                    size: 16,
                    color: Colors.black, // Changed from white to black since background is white
                  ),
                  SizedBox(width: 4),
                  Text(
                    widget.group != null ? 'Modify Group' : 'Add Group', // Dynamic title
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
                            color: Colors.black, // Changed from white to black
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
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Group Code row
                  Row(
                    children: [
                      Container(
                        width: 80,
                        child: Text(
                          'Group Code:',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        width: 120,
                        height: 22,
                        child: TextField(
                          controller: _groupCodeController,
                          enabled: !_automaticCodeGeneration, // Disable if auto generation is on
                          style: TextStyle(fontSize: 11),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.zero,
                              borderSide: BorderSide(color: Color(0xFF808080)),
                            ),
                            filled: true,
                            fillColor: _automaticCodeGeneration ? Colors.grey[200] : Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Row(
                        children: [
                          Container(
                            width: 13,
                            height: 13,
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xFF808080)),
                              color: Colors.white,
                            ),
                            child: Checkbox(
                              value: _automaticCodeGeneration,
                              onChanged: (value) {
                                setState(() {
                                  _automaticCodeGeneration = value!;
                                });
                              },
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                              activeColor: Colors.transparent,
                              checkColor: Colors.black,
                              side: BorderSide.none,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Automatic Code Generation',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  // Group Name row
                  Row(
                    children: [
                      Container(
                        width: 80,
                        child: Text(
                          'Group Name:',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          height: 22,
                          child: TextField(
                            controller: _groupNameController,
                            style: TextStyle(fontSize: 11),
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.zero,
                                borderSide: BorderSide(color: Color(0xFF808080)),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  // Show in POS Item Search checkbox
                  Row(
                    children: [
                      SizedBox(width: 88),
                      Container(
                        width: 13,
                        height: 13,
                        decoration: BoxDecoration(
                          border: Border.all(color: Color(0xFF808080)),
                          color: Colors.white,
                        ),
                        child: Checkbox(
                          value: _showInPosItemSearch,
                          onChanged: (value) {
                            setState(() {
                              _showInPosItemSearch = value!;
                            });
                          },
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                          activeColor: Colors.transparent,
                          checkColor: Colors.black,
                          side: BorderSide.none,
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Show in POS Item Search',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(height: 80), // Empty space area
                ],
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
                      onPressed: _saveGroup,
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

  // Extracted save method for better organization
  void _saveGroup() async {
    // Validation
    if (_groupNameController.text.trim().isEmpty) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Please enter group name',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
      return;
    }

    try {
      print("grouppppppppppppppppppppp${widget.group}");
      if (widget.group != null) {
        // Update existing group

        await createGroup(
          groupId: widget.group?['Group ID'],
          groupCode: _groupCodeController.text.trim(),
          groupName: _groupNameController.text.trim(),
          flgShowInItemSearch: _showInPosItemSearch ? 1 : 0,
        );
      } else {
        // Create new group
        await createGroup(
          groupCode: _groupCodeController.text.trim(),
          groupName: _groupNameController.text.trim(),
          flgShowInItemSearch: _showInPosItemSearch ? 1 : 0,
        );
      }

      // Close dialog and return success
      Navigator.of(context).pop(true);
    } catch (e) {
      // Handle error
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Failed to save group: ${e.toString()}',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
    }
  }

  String removeLeadingZeros(String code) =>
      code.replaceFirst(RegExp(r'^0+'), '');

  String _paramSafeName(String name) =>
      name.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');

  Future<void> createGroup({
    double? groupId,
    required String groupCode,
    required String groupName,
    int? lastGroupCode,
    int? unitId,
    String enteredBy = 'ADMIN',
    DateTime? entryDate,
    int flgDeleted = 0,
    int flgShowInItemSearch = 1,
  }) async {
    print("Processing group: $groupId");
    final lastGroupCodeValue = removeLeadingZeros(groupCode);
    final currentTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

    if (groupId == null) {
      // ---------------- INSERT ----------------
      await databaseService.create('[Group Mst]', {
        'Group Code': groupCode,
        'Group Name': groupName,
        'LAST GROUP CODE': lastGroupCodeValue,
        if (unitId != null) 'Unit ID': unitId,
        'Entered By': enteredBy,
        'Entry Date': currentTime,
        'flgdeleted': flgDeleted,
        'flgshowinitemsearch': flgShowInItemSearch,
      });
    } else {
      // ---------------- UPDATE ----------------
      final safeParam = _paramSafeName('Group ID'); // "Group_ID"
      print(safeParam);

      await databaseService.update(
        'Group Mst',
        {
          'Group Code': groupCode,
          'Group Name': groupName,
          'LAST GROUP CODE': lastGroupCodeValue,
          if (unitId != null) 'Unit ID': unitId,
          'Entered By': enteredBy,
          'Entry Date': currentTime,
          'flgdeleted': flgDeleted,
          'flgshowinitemsearch': flgShowInItemSearch,
        },
        '[Group ID] = @$safeParam',   // ✅ WHERE [Group ID] = @Group_ID
        {safeParam: groupId},         // ✅ binds @Group_ID
      );

    }
  }
}

// Usage example - corrected function
Future<bool?> showGroupDialog(
    BuildContext context, {
      Map<String, dynamic>? group,
    }) async {
  return await showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return GroupDialog(group: group); // Pass the group data to the dialog
    },
  );
}