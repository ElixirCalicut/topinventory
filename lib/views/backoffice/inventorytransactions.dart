import 'package:flutter/material.dart';

class PurchaseScreen extends StatefulWidget {
  final String action;
  const PurchaseScreen({Key? key, required this.action}) : super(key: key);

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState extends State<PurchaseScreen> {
  bool isChecked = false;
  late String selectedOption = 'Credit';
  List<String> options = ['Cash', 'Credit'];
  TextEditingController dateinput = TextEditingController();

  @override
  void initState() {
    dateinput.text = "26/08/2025";
    super.initState();
  }

  String title = '';
  late List<String> columns = [];

  List<DataColumn> getColumns() {
    return columns.map((column) {
      double width = 100; // default width for most columns

      if (column == 'Item Name' || column == 'Raw Material Name') {
        width = 850; // give more space for long names
      } else if (column == 'Unit' || column == 'Qty') {
        width = 60; // smaller columns
      }

      return DataColumn(
        label: SizedBox(
          width: width,
          child: Text(
            column,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
      );
    }).toList();
  }



  @override
  Widget build(BuildContext context) {
    if (widget.action == 'Local Purchase Order') {
      title = 'Purchase Entry';
      columns = [
        'Item Code',
        'Item Name',
        'Unit',
        'Purchase Rate',
        'Qty',
        'Gross',
        'Discount',
        'Taxable',
        'Tax %',
        'Tax Amount',
        'Total'
      ];
    } else if (widget.action == 'Purchase Return') {
      title = 'Purchase Return (Raw Materials)';
      columns = [
        '',
        'Code',
        'Raw Material Name',
        'Unit',
        'Rate',
        'Qty',
        'Total',
        'Modify',
        'Delete'
      ];
    } else if (widget.action == 'Wastage Entry') {
      title = 'Wastage Entry (Raw Materials)';
      columns = [
        '',
        'Code',
        'Raw Material Name',
        'Reason',
        'Unit',
        'Rate',
        'Qty',
        'Total',
        'Modify',
        'Delete'
      ];
    } else {
      title = 'Purchase Entry';
      columns = [
        'Item Code',
        'Item Name',
        'Unit',
        'Purchase Rate',
        'Qty',
        'Gross',
        'Discount',
        'Taxable',
        'Tax %',
        'Tax Amount',
        'Total'
      ];
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(MediaQuery.sizeOf(context).width * 0.031),
        child: AppBar(
          backgroundColor: const Color.fromRGBO(21, 23, 24, 1.0),
          automaticallyImplyLeading: false,
          title: Text(
            widget.action,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w600, fontSize: 28),
          ),
          actions: [
            _buildAppBarButton(context, 'New Purchase (F1)', 'assets/images/pireal.png', 0.07),
            _buildAppBarButton(context, 'Save (F2)', 'assets/images/p2real.png', 0.045),
            _buildAppBarButton(context, 'Print (F3)','assets/images/p3real.png', 0.045),
            _buildAppBarButton(context, 'Search (F5)','assets/images/p4real.png', 0.06),
            _buildAppBarButton(context, 'Delete Purchase', 'assets/images/p5real.png', 0.07),
            _buildAppBarButton(context, 'Close', 'assets/images/d8.png', 0.035),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.grey[200],
          child: Column(
            children: [
              SizedBox(height: 8),
              _buildHeaderSection(),
              SizedBox(height: 8),
              _buildActionButtonsRow(),
              _buildItemEntrySection(),
              _buildDataTable(),
              _buildBottomSection(),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildAppBarButton(
      BuildContext context, String text, String imagePath, double widthFactor) {
    return Center(
      child: InkWell(
        onTap: () {
          if (text == 'Close') {
            Navigator.of(context).pop();
          }
        },
        borderRadius: BorderRadius.circular(8), // optional ripple radius
        child: Container(
          width: MediaQuery.sizeOf(context).width * widthFactor,
          height: 40, // reduced height for AppBar button
          margin: const EdgeInsets.symmetric(horizontal: 2.0),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6F7),
         //   borderRadius: BorderRadius.circular(8), // optional rounded corners
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imagePath,
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 4),
              Text(
                text,
                style: const TextStyle(fontSize: 12), // slightly bigger font
              ),
            ],
          ),
        ),
      ),
    );
  }




  // Widget _buildAppBarButton(BuildContext context, String text, IconData icon, double widthFactor) {
  //   return Center(
  //     child: Container(
  //       width: MediaQuery.sizeOf(context).width * widthFactor,
  //       height: MediaQuery.sizeOf(context).width * 0.02,
  //       margin: const EdgeInsets.symmetric(horizontal: 5.0),
  //       decoration: const BoxDecoration(
  //         color: Color(0xFFF5F6F7),
  //         // gradient: LinearGradient(
  //         //   colors: [Colors.grey, Colors.grey],
  //         //   begin: Alignment.centerLeft,
  //         //   end: Alignment.centerRight,
  //         // ),
  //       ),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Icon(icon, size: 14),
  //           Padding(
  //             padding: EdgeInsets.all(4.0),
  //             child: Text(text, style: TextStyle(fontSize: 10)),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildHeaderSection() {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.white54,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // First Row - Purchase Info
          Row(
            children: [
              _buildLabelField('Purchase Order No:', '', 150),
              const SizedBox(width: 20),
              _buildLabelField('Purchase Order Date:', dateinput.text, 120),
              const SizedBox(width: 20),
              _buildLabelDropdown('Payment Mode:', selectedOption, 120),
            ],
          ),
          const SizedBox(height: 12),

          // Second Row - Supplier Info
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Supplier:',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 250, // fixed length
                child: Container(
                  height: 25,
                  decoration: BoxDecoration(
                    color: Colors.white70, // background color
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(6), // rounded corners
                  ),
                  child: const TextField(
                    style: TextStyle(fontSize: 12),
                    decoration: InputDecoration(
                      isDense: true, // keeps compact height
                      filled: true, // 👈 ensures background is applied
                      fillColor: Colors.transparent, // let Container color show
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _buildSmallButton(Icons.add_circle, Colors.green),
              const SizedBox(width: 6),
              _buildSmallImageButton('assets/images/p4real.png'),
              // const SizedBox(width: 10),
              // _buildLabelField('Supplier Balance:', '', 100),
              const SizedBox(width: 600),
              _buildSmallImageButton('assets/images/p6real.png'),
              const SizedBox(width: 2),
              const Text(
                'Supplier Ledger..',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),



          // Third Row - Invoice Info
          // Row(
          //   children: [
          //     _buildLabelField('Supplier Invoice No:', '', 150),
          //     const SizedBox(width: 20),
          //     _buildLabelField('Supplier Invoice Date:', '', 150),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildLabelField(String label, String value, double width) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: width,
          child: TextField(
            controller: label.contains('Date') ? dateinput : null,
            style: const TextStyle(fontSize: 12),
            decoration: InputDecoration(
              isDense: true, // makes it compact
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            ),
          ),
        ),
      ],
    );
  }


  Widget _buildLabelDropdown(String label, String value, double width) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: width,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 0),
            decoration: BoxDecoration(
              color: Colors.grey[200], // light grey background
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedOption,
                isExpanded: true,
                isDense: true, // 👈 reduces vertical height
                icon: const Icon(Icons.arrow_drop_down, size: 16), // smaller arrow
                style: const TextStyle(fontSize: 12, color: Colors.black),
                onChanged: (newValue) {
                  setState(() {
                    selectedOption = newValue!;
                  });
                },
                items: options.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(fontSize: 12)),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }



  Widget _buildSmallButton(IconData icon, Color color) {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        color: Colors.grey.shade200,
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {
          // Add your button functionality here
        },
        icon: Icon(icon, color: color, size: 14),
      ),
    );
  }
  Widget _buildSmallImageButton(String imagePath) {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(4), // optional rounded look
      ),
      child: Image.asset(
        imagePath,
        width: 14,
        height: 14,
      ),
    );
  }

  Widget _buildActionButtonsRow() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      color: Colors.grey[700],
      child: Row(
        children: [
          _buildActionButton('Add Item (F6)', Icons.add_circle, Colors.green),
          SizedBox(width: 3),
          _buildActionButton('Modify Item (F7)', Icons.mode_edit, Colors.yellow),
          SizedBox(width: 3),
          _buildActionButton('Remove Item', Icons.remove_circle, Colors.red),

          SizedBox(width: 30),
          _buildActionLink('Item Purchase History', Icons.history, Colors.blue),
          Spacer(),
          _buildActionLink('Create new item', Icons.add, Colors.green),
          SizedBox(width: 3),
          _buildActionLink('Barcode', Icons.qr_code, Colors.purple),
          SizedBox(width: 3),
          _buildActionLink('Documents', Icons.document_scanner, Colors.teal),
        ],
      ),
    );
  }

  Widget _buildActionButton(String text, IconData icon, Color iconColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 14),
          SizedBox(width: 4),
          Text(text, style: TextStyle(fontSize: 12, color: Colors.black)),
        ],
      ),
    );
  }
  Widget _buildActionLink(String text, IconData icon, Color iconColor) {
    return InkWell(
      onTap: () {
        // Add your button functionality here
      },
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: iconColor, size: 14),
            const SizedBox(width: 4),
            Text(
              text,
              style:  TextStyle(fontSize: 14, color:(text=='Item Purchase History')?Colors.green:Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemEntrySection() {
    return Container(
      padding: EdgeInsets.all(12),
      color: Colors.grey[100],
      child: Row(
        children: [
          _buildItemField('Item Code', 100),
          _buildItemField('Item Name', 200),
          _buildItemField('Unit', 100),
          _buildItemField('Qty', 80),
          _buildItemField('Pur. Rate', 100),
          _buildItemField('Total', 100),
        ],
      ),
    );
  }

  Widget _buildItemField(String label, double width) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Container(
          width: width,
          height: 25,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey),
          ),
          child: TextField(
            style: TextStyle(fontSize: 11),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDataTable() {
    return Container(
      height: 500,
      width:MediaQuery.of(context).size.width,
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        color: Colors.white,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 20,
          headingRowHeight: 30,
          dataRowHeight: 25,
          headingRowColor: MaterialStateColor.resolveWith((states) => Colors.grey[200]!),
          border: TableBorder.all(color: Colors.grey, width: 0.5),
          columns: getColumns(),
          rows: [], // Empty for now - you can add your data rows here
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Comments section
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Comments/Remarks:',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey),
                  ),
                  child: TextField(
                    maxLines: null,
                    expands: true,
                    style: TextStyle(fontSize: 12),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(8),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Text('Total Lines: ',
                        style: TextStyle(
                            fontSize: 11,
                            color: Colors.green,
                            fontWeight: FontWeight.w500)),
                    Text('0',
                        style: TextStyle(
                            fontSize: 11,
                            color: Colors.green,
                            fontWeight: FontWeight.w500)),
                    SizedBox(width: 40),
                    Text('Total Qty: ',
                        style: TextStyle(
                            fontSize: 11,
                            color: Colors.green,
                            fontWeight: FontWeight.w500)),
                    Text('0',
                        style: TextStyle(
                            fontSize: 11,
                            color: Colors.green,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),

          // Add responsive space between comments and totals
      Expanded(
        flex: 4,
        child:Container()),

          // Totals section
          Expanded(
            flex: 2,
            child:Container(
              width: double.infinity,
              padding: EdgeInsets.all(8), // optional padding around the column
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1), // black border
                borderRadius: BorderRadius.circular(4), // optional rounded corners
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildTotalRow('Gross:', '0.00', false),
                  _buildTotalRow('Discount Total:', '0.00', false, color: Colors.red),
                  _buildTotalRow('Taxable:', '0.00', false),
                  _buildTotalRow('VAT Total:', '0.00', false),
                  SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(33, 55, 70, 1.0),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Amount',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                        Text(
                          '0.00',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          ),
        ],
      ),
    );
  }


  Widget _buildTotalRow(String label, String amount, bool isTotal, {Color? color}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color ?? Colors.black,
            ),
          ),
          Container(
            width: 300,
            padding: EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(4),
              color: Colors.white,
            ),
            child: TextField(
              controller: TextEditingController(text: amount),
              style: TextStyle(fontSize: 12, color: color ?? Colors.black),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true, // reduces vertical space
                contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }


}