import 'package:flutter/material.dart';

class POSSalesScreen extends StatefulWidget {
  @override
  _POSSalesScreenState createState() => _POSSalesScreenState();
}

class _POSSalesScreenState extends State<POSSalesScreen> {
  String currentTime = "4:43:28 PM";
  String currentDate = "10/03/2025";
  int totalLines = 1;
  int totalQty = 1;
  double itemTotal = 1.000;
  double totalAmount = 1.000;
  String discount = "";
  String roundOff = "";
  double tendered = 0.0;
  double balance = 0.0;

  List<SalesItem> items = [
    SalesItem("100000000016", "new", "PCS", 1, 1, 1.0),
  ];

  TextEditingController qtyController = TextEditingController(text: "1");
  TextEditingController itemCodeController = TextEditingController();
  TextEditingController itemNameController = TextEditingController();
  bool itemRateIncludingTax = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2D2D30),
      body: Column(
        children: [
          // Top Header with time and branding
          Container(
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4A4A4A), Color(0xFF6A6A6A)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Spacer(),
                Text(
                  'eli_irPOS',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 2,
                  ),
                ),
                Spacer(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      currentTime,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      currentDate,
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Toolbar with function buttons
          Container(
            height: 50,
            color: Color(0xFFE0E0E0),
            child: Row(
              children: [
                _buildToolbarButton('New Sale (Ctrl+3)',
                    Icons.add_shopping_cart, Color(0xFF4CAF50)),
                _buildToolbarButton(
                    'New Delivery', Icons.local_shipping, Color(0xFF2196F3)),
                _buildToolbarButton('Item Return (F12)', Icons.keyboard_return,
                    Color(0xFFFF9800)),
                _buildToolbarButton(
                    'Hold (F6)', Icons.pause_circle, Color(0xFF9C27B0)),
                _buildToolbarButton(
                    'Recall (F7)', Icons.restore, Color(0xFF607D8B)),
                _buildToolbarButton('Search', Icons.search, Color(0xFF795548)),
                _buildToolbarButton('Close', Icons.close, Color(0xFFF44336)),
              ],
            ),
          ),

          Expanded(
            child: Row(
              children: [
                // Left Panel - Item Entry and Table
                Expanded(
                  flex: 7,
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        // Item Entry Row
                        Container(
                          padding: EdgeInsets.all(12),
                          color: Color(0xFFF5F5F5),
                          child: Row(
                            children: [
                              // Qty field
                              Container(
                                width: 60,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Qty',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold)),
                                    Container(
                                      height: 32,
                                      child: TextField(
                                        controller: qtyController,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          filled: true,
                                          fillColor: Colors.white,
                                        ),
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),

                              // Item Code field
                              Container(
                                width: 150,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Item Code',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold)),
                                    Container(
                                      height: 32,
                                      child: TextField(
                                        controller: itemCodeController,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          filled: true,
                                          fillColor: Colors.white,
                                        ),
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),

                              // Item Name field
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Item Name',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold)),
                                    Container(
                                      height: 32,
                                      child: TextField(
                                        controller: itemNameController,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          filled: true,
                                          fillColor: Colors.white,
                                        ),
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),

                              // Checkbox and buttons
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: itemRateIncludingTax,
                                        onChanged: (value) {
                                          setState(() {
                                            itemRateIncludingTax = value!;
                                          });
                                        },
                                      ),
                                      Text('Item rate is including Tax',
                                          style: TextStyle(fontSize: 10)),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(width: 12),

                              // OK and Search buttons
                              Column(
                                children: [
                                  Container(
                                    width: 60,
                                    height: 32,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.check, size: 14),
                                          SizedBox(width: 2),
                                          Text('OK',
                                              style: TextStyle(fontSize: 10)),
                                        ],
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF4CAF50),
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.all(0),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 8),

                              // Search Item button
                              Container(
                                width: 100,
                                height: 32,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.search, size: 14),
                                      SizedBox(width: 4),
                                      Text('Search Item (F8)',
                                          style: TextStyle(fontSize: 9)),
                                    ],
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFF2196F3),
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.all(0),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Sales Table
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xFFCCCCCC)),
                            ),
                            child: Column(
                              children: [
                                // Table Header
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                        bottom: BorderSide(
                                            color: Colors.white, width: 1)),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                          flex: 3,
                                          child: Text('Code',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black))),
                                      Expanded(
                                          flex: 3,
                                          child: Text('Item Name',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('Unit',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('Rate',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('Qty',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('Total',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black))),
                                    ],
                                  ),
                                ),

                                // Table Row (Selected item)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 8),
                                  color: Colors.blue,
                                  child: Row(
                                    children: [
                                      Expanded(
                                          flex: 3,
                                          child: Text('100000000016',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.white))),
                                      Expanded(
                                          flex: 3,
                                          child: Text('new',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.white))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('PCS',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.white))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('1',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.white))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('1',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.white))),
                                      Expanded(
                                          flex: 1,
                                          child: Text('1.0',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.white))),
                                    ],
                                  ),
                                ),

                                // Empty space for more items
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xFF2E8B57),
                                      // gradient: LinearGradient(
                                      //   colors: Color(0xFF2E8B57),
                                      //   begin: Alignment.topCenter,
                                      //   end: Alignment.bottomCenter,
                                      // ),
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

                // Right Panel - Totals and Summary
                Container(
                  width: 280,
                  child: Column(
                    children: [
                      // Total Lines and Qty
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Color(0xFF00BCD4),
                          border: Border(
                              bottom:
                                  BorderSide(color: Colors.white, width: 1)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Text('Total Lines',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold)),
                                  Text('$totalLines',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            Container(
                                width: 1, height: 40, color: Colors.white),
                            Expanded(
                              child: Column(
                                children: [
                                  Text('Total Qty',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold)),
                                  Text('$totalQty',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Inclusive Total label
                      Container(
                        padding: EdgeInsets.all(8),
                        color: Color(0xFF4DD0E1),
                        width: double.infinity,
                        child: Text('Inclusive Total',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold)),
                      ),

                      // Item Total
                      Container(
                        padding: EdgeInsets.all(16),
                        color: Color(0xFFB0BEC5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Item Total',
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.bold)),
                            Text(itemTotal.toStringAsFixed(3),
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),

                      // Discount
                      Container(
                        padding: EdgeInsets.all(16),
                        color: Color(0xFF90A4AE),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Discount',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold)),
                            Text(discount,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16)),
                          ],
                        ),
                      ),

                      // Round Off
                      Container(
                        padding: EdgeInsets.all(16),
                        color: Color(0xFF78909C),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Round Off:',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold)),
                            Text(roundOff,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16)),
                          ],
                        ),
                      ),

                      // Empty space
                      Container(
                        height: 40,
                        color: Color(0xFF607D8B),
                      ),
                      const Spacer(),
                      // Total Amount
                      Container(
                        height: 160,
                        child: Column(
                          mainAxisSize: MainAxisSize.min, // 👈 Makes it fit content
                          children: [
                            // Total Amount section
                            Container(
                              width: double.infinity, // stretch horizontally
                              padding: const EdgeInsets.all(20),
                              color: const Color(0xFF37474F),
                              child:   Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Total Amount',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '${totalAmount.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      color: Color(0xFF4CAF50),
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Payment buttons
                            SizedBox(
                              height: 40,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 40,
                                      color: Colors.red,
                                      child: const Center(
                                        child: Text('Tendered',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 40,
                                      color: Colors.red,
                                      child: const Center(
                                        child: Text('Balance',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Payment Buttons
          Container(
            height: 60,
            color: Color(0xFF455A64),
            child: Row(
              children: [
                _buildPaymentButton(Icons.add_circle, Color(0xFF4CAF50)),
                _buildPaymentButton(Icons.edit, Color(0xFFFF9800)),
                _buildPaymentButton(Icons.attach_money, Color(0xFF9C27B0)),
                _buildPaymentButton(Icons.remove_circle, Color(0xFFF44336)),
                _buildPaymentButton(
                    Icons.vertical_align_bottom, Color(0xFF607D8B)),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(4),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('Credit (F1)',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2196F3),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(4),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.money, size: 16),
                          SizedBox(width: 4),
                          Text('Cash(F2)',
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4CAF50),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(4),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.credit_card, size: 16),
                          SizedBox(width: 4),
                          Text('Credit Card(F3)',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF3F51B5),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbarButton(String text, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 1),
        child: ElevatedButton(
          onPressed: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16),
              SizedBox(width: 4),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            padding: EdgeInsets.symmetric(horizontal: 4),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentButton(IconData icon, Color color) {
    return Container(
      width: 50,
      margin: EdgeInsets.all(4),
      child: ElevatedButton(
        onPressed: () {},
        child: Icon(icon, size: 20),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          padding: EdgeInsets.all(8),
        ),
      ),
    );
  }
}

class SalesItem {
  final String code;
  final String itemName;
  final String unit;
  final int rate;
  final int qty;
  final double total;

  SalesItem(
      this.code, this.itemName, this.unit, this.rate, this.qty, this.total);
}
