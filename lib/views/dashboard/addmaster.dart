import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:topinv/views/core/db/storedprocedure.dart';
import 'package:topinv/views/dashboard/dialog.dart';

class BrandDialog extends StatefulWidget {
  final String? initialMasterData;
  final Map<String,dynamic>? master;

  const BrandDialog({Key? key, this.initialMasterData,this.master}) : super(key: key);

  @override
  _BrandDialogState createState() => _BrandDialogState();
}

class _BrandDialogState extends State<BrandDialog> {
  final TextEditingController _brandNameController = TextEditingController();
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _unitNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Set initial value if provided
    print("master dataaaaaaaaaaaaaaaaaaa${widget.master}");
    if (widget.master != null) {
      // Editing existing group
      print("master dataaaaaaaaaaaaaaaaaaa${widget.master}");
      if (widget.initialMasterData == 'Brand') {
        _brandNameController.text =
            widget.master?['Brand Name']?.toString() ?? '';
      }
      else if (widget.initialMasterData == 'Bank') {
        _bankNameController.text =
            widget.master?['Bank Name']?.toString() ?? '';
      }
      else if (widget.initialMasterData == 'Unit') {
        _unitNameController.text =
            widget.master?['Unit Name1']?.toString() ?? '';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 450,
        height: 380,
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
                // gradient: LinearGradient(
                //   begin: Alignment.topCenter,
                //   end: Alignment.bottomCenter,
                //   colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
                // ),
                color:Colors.grey.shade50,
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
                    'Add/Modify Brand',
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
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Brand Name row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 90,
                            child: Text(
                              (widget.initialMasterData=='Brand')?'Brand Name:':(widget.initialMasterData=='Unit')?'Unit':'Bank',
                              style: TextStyle(fontSize: 11),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              height: 22,
                              child: TextField(
                                controller: (widget.initialMasterData=='Brand')?_brandNameController:(widget.initialMasterData=='Unit')?_unitNameController:_bankNameController,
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

                      // Empty space area
                      Expanded(child: Container()),
                    ],
                  ),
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
                      onPressed: () async {
                        // Save logic here
                        // if(widget.initialMasterData=='Brand') {
                        //   String brandName = _brandNameController.text.trim();
                        //   if (brandName.isNotEmpty) {
                        //     print('Brand saved: $brandName');
                        //     await _saveBrand();
                        //     // Navigator.of(context).pop(true);
                        //   } else {
                        //     // Show validation message
                        //     ScaffoldMessenger.of(context).showSnackBar(
                        //       SnackBar(
                        //         content: Text('Please enter a brand name'),
                        //         duration: Duration(seconds: 2),
                        //       ),
                        //     );
                        //   }
                        // }
                        if (widget.initialMasterData == 'Unit') {
                          await _saveUnit();
                        } else if (widget.initialMasterData == 'Bank') {
                          await _saveBank();
                        } else if (widget.initialMasterData == 'Brand') {
                          await _saveBrand();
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
    _brandNameController.dispose();
    super.dispose();
  }

  Future<void> _saveBrand() async {
    // Validation
    if (_brandNameController.text.trim().isEmpty) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Please enter brand name',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
      return;
    }

    try {
      if (widget.master != null) {
        // Update existing brand
        await createBrand(
          brandId: widget.master!['Brand ID'],
          brandName: _brandNameController.text.trim(),
          enteredBy: 'ADMIN',
        );
      } else {
        // Create new brand
      print("dataaaaaaaaaaaaaaaaaaaaaaaa");
        await createBrand(
          brandName: _brandNameController.text.trim(),
          enteredBy: 'ADMIN',
        );
      }

      // Close dialog and return success

    } catch (e) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Failed to save brand: ${e.toString()}',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
    }
  }
  final DatabaseService databaseService = DatabaseService();

  String _paramSafeName(String name) =>
      name.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
  Future<void> createBrand({
    double? brandId,
    required String brandName,
    String enteredBy = 'ADMIN',
    DateTime? entryDate,
    int flgDeleted = 0,
  }) async {
    final currentTime =
    DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    print("create brandddddddddd$brandId");

     if (brandId == null) {
      // ---------------- INSERT ----------------
      await databaseService.create('[Brand Mst]', {
        'Brand Name': brandName,
        'Entered By': 1,
        'Entry Date': currentTime,
        'flgdeleted': flgDeleted,
      });
    Future.microtask(() {
      Navigator.of(context).pop(_brandNameController.text.trim());
    });
    }
    else {
      // ---------------- UPDATE ----------------
      final safeParam = _paramSafeName('Brand ID'); // "Brand_ID"

      await databaseService.update(
        'Brand Mst',
        {
          'Brand Name': brandName,
          'Entered By': 1,
          'Entry Date': currentTime,
          'flgdeleted': flgDeleted,
        },
        '[Brand ID] = @$safeParam', // ✅ WHERE [Brand ID] = @Brand_ID
        {safeParam: brandId},       // ✅ binds @Brand_ID
      );
      Future.microtask(() {
        Navigator.of(context).pop(_brandNameController.text.trim());
      });
    }
  }
  Future<void> createBank({
    double? bankId,
    required String bankName,
    String enteredBy = 'ADMIN',
    DateTime? entryDate,
    int flgDeleted = 0,
  }) async {
    final currentTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    print("create bank >>> $bankId");

    if (bankId == null) {
      // ---------------- INSERT ----------------
      await databaseService.create('[Bank Mst]', {
        'Bank Name': bankName,
        'Entered By': 1,
        'Entry Date': currentTime,
        'flgdeleted': flgDeleted,
      });
      Future.microtask(() {
        Navigator.of(context).pop(bankName);
      });
    } else {
      // ---------------- UPDATE ----------------
      final safeParam = _paramSafeName('Bank ID');

      await databaseService.update(
        'Bank Mst',
        {
          'Bank Name': bankName,
          'Entered By': 1,
          'Entry Date': currentTime,
          'flgdeleted': flgDeleted,
        },
        '[Bank ID] = @$safeParam',
        {safeParam: bankId},
      );
      Future.microtask(() {
        Navigator.of(context).pop(bankName);
      });
    }
  }

  Future<void> _saveBank() async {
    if (_bankNameController.text.trim().isEmpty) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Please enter bank name',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
      return;
    }

    try {
      if (widget.master != null) {
        await createBank(
          bankId: widget.master!['Bank ID'],
          bankName: _bankNameController.text.trim(),
        );
      } else {
        await createBank(
          bankName: _bankNameController.text.trim(),
        );
      }
    } catch (e) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Failed to save bank: ${e.toString()}',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
    }
  }
  Future<void> createUnit({
    double? unitId,
    required String unitName,
    String enteredBy = 'ADMIN',
    DateTime? entryDate,
    int flgDeleted = 0,
  }) async {
    final currentTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    print("create unit >>> $unitId");

    if (unitId == null) {
      // ---------------- INSERT ----------------
      await databaseService.create('[Unit Mst]', {
        'Unit Name1': unitName,
        'Entered By': enteredBy,
        'Entry Date': currentTime,
        'flgdeleted': flgDeleted,
      });
      Future.microtask(() {
        Navigator.of(context).pop(unitName);
      });
    } else {
      // ---------------- UPDATE ----------------
      final safeParam = _paramSafeName('Unit ID');

      await databaseService.update(
        'Unit Mst',
        {
          'Unit Name1': unitName,
          'Entered By': enteredBy,
          'Entry Date': currentTime,
          'flgdeleted': flgDeleted,
        },
        '[Unit ID] = @$safeParam',
        {safeParam: unitId},
      );
      Future.microtask(() {
        Navigator.of(context).pop(unitName);
      });
    }
  }

  Future<void> _saveUnit() async {
    if (_unitNameController.text.trim().isEmpty) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Please enter unit name',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
      return;
    }

    try {
      if (widget.master != null) {
        await createUnit(
          unitId: widget.master!['Unit ID'],
          unitName: _unitNameController.text.trim(),
        );
      } else {
        await createUnit(
          unitName: _unitNameController.text.trim(),
        );
      }
    } catch (e) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Failed to save unit: ${e.toString()}',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
    }
  }

}




// Updated usage function - now properly passes the initialBrandName parameter
Future<String?> showAddMasterDialog(BuildContext context, String? initialBrandName,{
  Map<String, dynamic>? master, // optional
}) async {
  return await showDialog<String>(
    context: context,
    builder: (BuildContext context) {
      return BrandDialog(initialMasterData: initialBrandName, master: master);
    },
  );
}