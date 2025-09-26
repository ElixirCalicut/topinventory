
import 'package:flutter/material.dart';

class ItemDetailsDialog extends StatefulWidget {
  @override
  _ItemDetailsDialogState createState() => _ItemDetailsDialogState();
}

class _ItemDetailsDialogState extends State<ItemDetailsDialog> {
  final TextEditingController _itemCodeController = TextEditingController();
  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _arabicNameController = TextEditingController();
  final TextEditingController _purchasePriceController = TextEditingController();
  final TextEditingController _salePriceController = TextEditingController();
  final TextEditingController _reorderLevelController = TextEditingController();
  final TextEditingController _openingStockController = TextEditingController();
  final TextEditingController _currentStockController = TextEditingController();
  final TextEditingController _hsnController = TextEditingController();
  final TextEditingController _remarksController = TextEditingController();

  String _selectedGroup = '';
  String _selectedSubGroup = '';
  String _selectedUnit = '';
  String _selectedBrand = '';
  String _selectedTaxPercent = '5.00';
  bool _lockedPrice = false;
  bool _showItemList = false;

  List<Map<String, String>> _alternateUnits = [];

  final List<String> _groups = ['BAKERY', 'BEVERAGES', 'DAIRY', 'SNACKS'];
  final List<String> _subGroups = ['CAKES', 'PASTRIES', 'BREAD', 'COOKIES'];
  final List<String> _units = ['PCS', 'KG', 'LTR', 'BOX', 'PACK'];
  final List<String> _brands = ['LOCAL', 'PREMIUM', 'IMPORTED', 'ORGANIC'];
  final List<String> _taxOptions = ['0.00', '5.00', '12.00', '18.00', '28.00'];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 750,
        height: 650,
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
            _buildTitleBar(),

            // Toolbar
            _buildToolbar(),

            // Main content
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    // Group and Sub-Group row
                    _buildGroupRow(),
                    SizedBox(height: 12),


                    _buildSubGroupRow(),
                    SizedBox(height: 12),
                    // Item Code row
                    _buildItemCodeRow(),
                    SizedBox(height: 12),

                    // Item Name and Arabic Name row
                    _buildNameRow(),
                    SizedBox(height: 12),

                    // Unit and Brand row
                    _buildUnitBrandRow(),
                    SizedBox(height: 12),

                    // Price row
                    _buildPriceRow(),
                    SizedBox(height: 12),

                    // Stock and Tax row
                    _buildStockTaxRow(),
                    SizedBox(height: 12),

                    // Opening Stock and Current Stock row
                    _buildStockLevelsRow(),
                    SizedBox(height: 12),

                    // Remarks row
                    _buildRemarksRow(),
                    SizedBox(height: 16),

                    // Alternate Unit section
                    Expanded(
                      child: _buildAlternateUnitSection(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleBar() {
    return Container(
      height: 28,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: 8),
          Icon(Icons.inventory, size: 16, color: Colors.white),
          SizedBox(width: 4),
          Text(
            'Add/Modify Item Details',
            style: TextStyle(color: Colors.white, fontSize: 11),
          ),
          Spacer(),
          InkWell(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 18,
              height: 18,
              margin: EdgeInsets.only(right: 4),
              child: Center(
                child: Text('×', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Color(0xFFE8E8E8),
        border: Border(bottom: BorderSide(color: Color(0xFF808080))),
      ),
      child: Row(
        children: [
          SizedBox(width: 8),
          Text('Item', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          SizedBox(width: 8),
          _buildToolbarButton(Icons.add, 'New Item\n(F9)', Colors.green),
          SizedBox(width: 4),
          _buildToolbarButton(Icons.save, 'Save\n(F7)', Colors.blue),
          SizedBox(width: 4),
          _buildToolbarButton(Icons.remove_circle, 'Remove\nItem', Colors.red),
          SizedBox(width: 4),
          _buildToolbarButton(Icons.qr_code, 'Barcode', Colors.black),
          SizedBox(width: 4),
          _buildToolbarButton(Icons.close, 'Close', Colors.orange),
          Spacer(),
          Text('Item', style: TextStyle(fontSize: 10)),
          SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildToolbarButton(IconData icon, String label, Color color) {
    return Container(
      width: 50,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: color),
          Text(label, style: TextStyle(fontSize: 8), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildGroupRow() {
    return Row(
      children: [
        _buildLabeledDropdown('Group:', _selectedGroup, _groups, 600, (value) => setState(() => _selectedGroup = value!)),
        SizedBox(width: 8),
        _buildRefreshButton(),

      ],
    );
  }
  Widget _buildSubGroupRow() {
    return Row(
      children: [

        _buildLabeledDropdown('Sub-Group:', _selectedSubGroup, _subGroups, 600, (value) => setState(() => _selectedSubGroup = value!)),
        SizedBox(width: 8),
        _buildRefreshButton(),
      ],
    );
  }
  Widget _buildItemCodeRow() {
    return Row(
      children: [
        _buildLabeledTextField('Item Code:', _itemCodeController, 200),
        SizedBox(width: 16),
        _buildButton('Generate', () {}),
      ],
    );
  }

  Widget _buildNameRow() {
    return Row(
      children: [
        _buildLabeledTextField('Item Name:', _itemNameController, 200),
        SizedBox(width: 24),
        _buildLabeledTextField('Arabic Name:', _arabicNameController, 200),
      ],
    );
  }

  Widget _buildUnitBrandRow() {
    return Row(
      children: [
        _buildLabeledDropdown('Unit:', _selectedUnit, _units, 120, (value) => setState(() => _selectedUnit = value!)),
        SizedBox(width: 8),
        _buildRefreshButton(),
        SizedBox(width: 32),
        _buildLabeledDropdown('Brand:', _selectedBrand, _brands, 200, (value) => setState(() => _selectedBrand = value!)),
        SizedBox(width: 8),
        _buildRefreshButton(),
      ],
    );
  }

  Widget _buildPriceRow() {
    return Row(
      children: [
        _buildLabeledTextField('Purchase Price:', _purchasePriceController, 120),
        SizedBox(width: 24),
        _buildLabeledTextField('Sale Price:', _salePriceController, 120),
        SizedBox(width: 8),
        _buildCheckbox('Locked Price', _lockedPrice, (value) => setState(() => _lockedPrice = value!)),
        SizedBox(width: 16),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: Colors.black),
          child: Text('Profit:        0%', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildStockTaxRow() {
    return Row(
      children: [
        _buildLabeledTextField('Re-order Level:', _reorderLevelController, 120),
        SizedBox(width: 24),
        _buildLabeledDropdown('Tax%:', _selectedTaxPercent, _taxOptions, 80, (value) => setState(() => _selectedTaxPercent = value!)),
        SizedBox(width: 24),
        _buildLabeledTextField('HSN:', _hsnController, 150),
      ],
    );
  }

  Widget _buildStockLevelsRow() {
    return Row(
      children: [
        _buildLabeledTextField('Opening Stock:', _openingStockController, 120),
        SizedBox(width: 24),
        _buildLabeledTextField('Current Stock:', _currentStockController, 120),
        SizedBox(width: 8),
        _buildCheckbox('Show Item List', _showItemList, (value) => setState(() => _showItemList = value!)),
        SizedBox(width: 24),
        Text('IT', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        SizedBox(width: 24),
        _buildButton('Change Log', () {}),
      ],
    );
  }

  Widget _buildRemarksRow() {
    return Row(
      children: [
        Container(
          width: 80,
          child: Text('Remarks:', style: TextStyle(fontSize: 11)),
        ),
        Expanded(
          child: Container(
            height: 22,
            child: TextField(
              controller: _remarksController,
              style: TextStyle(fontSize: 11),
              decoration: _textFieldDecoration(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAlternateUnitSection() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFF808080)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Container(
                  height: 25,
                  color: Color(0xFF808080),
                  padding: EdgeInsets.only(left: 8),
                  alignment: Alignment.centerLeft,
                  child: Text('Alternate Unit', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
                Container(
                  height: 25,
                  color: Color(0xFFE8E8E8),
                  child: Row(
                    children: [
                      Expanded(child: _buildTableHeader('Item Code')),
                      Expanded(child: _buildTableHeader('Unit')),
                      Expanded(child: _buildTableHeader('Conv. Qty')),
                      Expanded(child: _buildTableHeader('Purchase Price')),
                      Expanded(child: _buildTableHeader('Sale Price')),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    color: Color(0xFFA0A0A0),
                    child: _alternateUnits.isEmpty
                        ? Container()
                        : ListView.builder(
                      itemCount: _alternateUnits.length,
                      itemBuilder: (context, index) => _buildTableRow(_alternateUnits[index]),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            decoration: BoxDecoration(
              color: Color(0xFFE8E8E8),
              border: Border(left: BorderSide(color: Color(0xFF808080))),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSideButton('New', () => _showAddAlternateUnitDialog()),
                SizedBox(height: 8),
                _buildSideButton('Modify', () {}),
                SizedBox(height: 8),
                _buildSideButton('Delete', () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabeledTextField(String label, TextEditingController controller, double width) {
    return Row(
      children: [
        Container(
          width: 80,
          child: Text(label, style: TextStyle(fontSize: 11,fontWeight: FontWeight.w500)),
        ),
        Container(
          width: width,
          height: 22,
          child: TextField(
            controller: controller,
            style: TextStyle(fontSize: 11),
            decoration: _textFieldDecoration(),
          ),
        ),
      ],
    );
  }

  Widget _buildLabeledDropdown(String label, String value, List<String> items, double width, void Function(String?) onChanged) {
    return Row(
      children: [
        Container(
          width: 80,
          child: Text(label, style: TextStyle(fontSize: 11,fontWeight: FontWeight.w500)),
        ),
        Container(
          width: width,
          height: 22,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xFF808080)),
            color: Colors.white,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value.isEmpty ? null : value,
              onChanged: onChanged,
              items: items.map((item) => DropdownMenuItem(
                  value: item,
                  child: Padding(
                      padding: EdgeInsets.only(left: 4),
                      child: Text(item, style: TextStyle(fontSize: 11))
                  )
              )).toList(),
              icon: Container(
                  margin: EdgeInsets.only(right: 4),
                  child: Icon(Icons.arrow_drop_down, size: 16)
              ),
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRefreshButton() {
    return Container(
      width: 22,
      height: 22,
      child: ElevatedButton(
        onPressed: () {},
        child: Icon(Icons.refresh, size: 14, color: Colors.black),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF90EE90),
          padding: EdgeInsets.zero,
          minimumSize: Size(22, 22),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
      ),
    );
  }

  Widget _buildButton(String text, VoidCallback onPressed) {
    return Container(
      height: 22,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(text, style: TextStyle(fontSize: 11, color: Colors.black)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFF0F0F0),
          side: BorderSide(color: Color(0xFF808080)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          padding: EdgeInsets.symmetric(horizontal: 12),
        ),
      ),
    );
  }

  Widget _buildSideButton(String text, VoidCallback onPressed) {
    return Container(
      width: 70,
      height: 28,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(text, style: TextStyle(fontSize: 10, color: Colors.black)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFF0F0F0),
          side: BorderSide(color: Color(0xFF808080)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Widget _buildCheckbox(String label, bool value, void Function(bool?) onChanged) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 13,
          height: 13,
          decoration: BoxDecoration(
              border: Border.all(color: Color(0xFF808080)),
              color: Colors.white
          ),
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity(horizontal: -4, vertical: -4),
            activeColor: Colors.transparent,
            checkColor: Colors.black,
            side: BorderSide.none,
          ),
        ),
        SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 11)),
      ],
    );
  }

  Widget _buildTableHeader(String text) {
    return Container(
      height: 25,
      decoration: BoxDecoration(
          border: Border(right: BorderSide(color: Color(0xFF808080)))
      ),
      padding: EdgeInsets.only(left: 4),
      alignment: Alignment.centerLeft,
      child: Text(text, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTableRow(Map<String, String> data) {
    return Container(
      height: 20,
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFF808080), width: 0.5))
      ),
      child: Row(
        children: [
          Expanded(child: Container(padding: EdgeInsets.only(left: 4), alignment: Alignment.centerLeft, child: Text(data['itemCode'] ?? '', style: TextStyle(fontSize: 10)))),
          Expanded(child: Container(padding: EdgeInsets.only(left: 4), alignment: Alignment.centerLeft, child: Text(data['unit'] ?? '', style: TextStyle(fontSize: 10)))),
          Expanded(child: Container(padding: EdgeInsets.only(left: 4), alignment: Alignment.centerLeft, child: Text(data['convQty'] ?? '', style: TextStyle(fontSize: 10)))),
          Expanded(child: Container(padding: EdgeInsets.only(left: 4), alignment: Alignment.centerLeft, child: Text(data['purchasePrice'] ?? '', style: TextStyle(fontSize: 10)))),
          Expanded(child: Container(padding: EdgeInsets.only(left: 4), alignment: Alignment.centerLeft, child: Text(data['salePrice'] ?? '', style: TextStyle(fontSize: 10)))),
        ],
      ),
    );
  }

  InputDecoration _textFieldDecoration() {
    return InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Color(0xFF808080))
      ),
      filled: true,
      fillColor: Colors.white,
    );
  }

  void _showAddAlternateUnitDialog() {
    final controllers = {
      'itemCode': TextEditingController(),
      'unit': TextEditingController(),
      'convQty': TextEditingController(),
      'purchasePrice': TextEditingController(),
      'salePrice': TextEditingController(),
    };

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Alternate Unit'),
        content: Container(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDialogTextField('Item Code', controllers['itemCode']!),
              SizedBox(height: 8),
              _buildDialogTextField('Unit', controllers['unit']!),
              SizedBox(height: 8),
              _buildDialogTextField('Conv. Qty', controllers['convQty']!),
              SizedBox(height: 8),
              _buildDialogTextField('Purchase Price', controllers['purchasePrice']!),
              SizedBox(height: 8),
              _buildDialogTextField('Sale Price', controllers['salePrice']!),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel')
          ),
          TextButton(
            onPressed: () {
              if (controllers['itemCode']!.text.isNotEmpty) {
                setState(() {
                  _alternateUnits.add({
                    'itemCode': controllers['itemCode']!.text,
                    'unit': controllers['unit']!.text,
                    'convQty': controllers['convQty']!.text,
                    'purchasePrice': controllers['purchasePrice']!.text,
                    'salePrice': controllers['salePrice']!.text,
                  });
                });
              }
              Navigator.pop(context);
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      ),
    );
  }
}

// Usage function
void showItemDetailsDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return ItemDetailsDialog();
    },
  );
}
