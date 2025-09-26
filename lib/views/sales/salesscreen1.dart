import 'package:flutter/material.dart';



class POSItem {
  final String code;
  final String name;
  final String unit;
  final double rate;
  final int qty;
  final double taxable;
  final double taxAmount;
  final double total;

  POSItem({
    required this.code,
    required this.name,
    required this.unit,
    required this.rate,
    required this.qty,
    required this.taxable,
    required this.taxAmount,
    required this.total,
  });
}

class POSScreen extends StatefulWidget {
  const POSScreen({Key? key}) : super(key: key);

  @override
  State<POSScreen> createState() => _POSScreenState();
}

class _POSScreenState extends State<POSScreen> {
  List<POSItem> items = [
    POSItem(
      code: '100000000096415',
      name: '0.5 HP WATER PUMP AUTOMATIC AQUA STRON',
      unit: 'PCS',
      rate: 350,
      qty: 1,
      taxable: 333.33,
      taxAmount: 16.67,
      total: 350.00,
    ),
    POSItem(
      code: '100000000747426',
      name: '1 1/2 INCH CP BALLVALVE MOST',
      unit: 'PCS',
      rate: 35,
      qty: 1,
      taxable: 33.33,
      taxAmount: 1.67,
      total: 35.00,
    ),
  ];

  double get totalAmount => items.fold(0, (sum, item) => sum + item.total);
  int get totalLines => items.length;
  int get totalQty => items.fold(0, (sum, item) => sum + item.qty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Column(
        children: [
          // Top AppBar
          Container(
            height: 60,
            color: const Color(0xFF2E2E2E),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  const Text(
                    'ellixirPOS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    '01:44:38',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(width: 20),
                  const Text(
                    '13 March 2024',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),

          // Toolbar
          Container(
            height: 50,
            color: Colors.grey[300],
            child: Row(
              children: [
                _buildToolbarButton(Icons.add, 'New Sale (Ctrl+3)', Colors.green),
                _buildToolbarButton(Icons.assignment_return, 'Item Return (F12)', Colors.blue),
                _buildToolbarButton(Icons.pause, 'Hold (F6)', Colors.orange),
                _buildToolbarButton(Icons.undo, 'Recall (F7)', Colors.red),
                _buildToolbarButton(Icons.search, 'Search', Colors.grey),
                _buildToolbarButton(Icons.close, 'Close', Colors.red),
              ],
            ),
          ),

          // Main Content
          Expanded(
            child: Row(
              children: [
                // Left side - Items list
                Expanded(
                  flex: 3,
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        // Header with input fields
                        Container(
                          padding: const EdgeInsets.all(8),
                          color: Colors.grey[100],
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 80,
                                child: Text('Qty', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(
                                width: 200,
                                child: Text('Item Code', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                              const Expanded(
                                child: Text('Item Name', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 50),
                              Container(
                                width: 80,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.cyan[100],
                                  border: Border.all(color: Colors.cyan),
                                ),
                                child: const Center(
                                  child: Text(
                                    'Total Lines\n2',
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                width: 80,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.cyan[100],
                                  border: Border.all(color: Colors.cyan),
                                ),
                                child: const Center(
                                  child: Text(
                                    'Total Qty\n2',
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Items table header
                        Container(
                          padding: const EdgeInsets.all(8),
                          color: Colors.grey[300],
                          child: const Row(
                            children: [
                              SizedBox(width: 50, child: Text('Code', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                              Expanded(child: Text('Item Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                              SizedBox(width: 50, child: Text('Unit', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center)),
                              SizedBox(width: 70, child: Text('Rate', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.right)),
                              SizedBox(width: 50, child: Text('Qty', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center)),
                              SizedBox(width: 80, child: Text('Taxable', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.right)),
                              SizedBox(width: 80, child: Text('Tax Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.right)),
                              SizedBox(width: 80, child: Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.right)),
                            ],
                          ),
                        ),

                        // Items list
                        Expanded(
                          child: ListView.builder(
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: index == 1 ? Colors.blue[100] : Colors.white,
                                  border: Border(
                                    bottom: BorderSide(color: Colors.grey[300]!),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(width: 50, child: Text(item.code.substring(0, 10), style: const TextStyle(fontSize: 10))),
                                    Expanded(child: Text(item.name, style: const TextStyle(fontSize: 11))),
                                    SizedBox(width: 50, child: Text(item.unit, style: const TextStyle(fontSize: 10), textAlign: TextAlign.center)),
                                    SizedBox(width: 70, child: Text(item.rate.toString(), style: const TextStyle(fontSize: 10), textAlign: TextAlign.right)),
                                    SizedBox(width: 50, child: Text(item.qty.toString(), style: const TextStyle(fontSize: 10), textAlign: TextAlign.center)),
                                    SizedBox(width: 80, child: Text(item.taxable.toStringAsFixed(2), style: const TextStyle(fontSize: 10), textAlign: TextAlign.right)),
                                    SizedBox(width: 80, child: Text(item.taxAmount.toStringAsFixed(2), style: const TextStyle(fontSize: 10), textAlign: TextAlign.right)),
                                    SizedBox(width: 80, child: Text(item.total.toStringAsFixed(2), style: const TextStyle(fontSize: 10), textAlign: TextAlign.right)),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

                        // Green area (empty space)
                        Expanded(
                          flex: 2,
                          child: Container(
                            color: const Color(0xFF4CAF50),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Right sidebar
                SizedBox(
                  width: 300,
                  child: Column(
                    children: [
                      // Item details section
                      Container(
                        padding: const EdgeInsets.all(16),
                        color: Colors.white,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.green, size: 20),
                                Text(' Ok'),
                                Spacer(),
                                Icon(Icons.search, color: Colors.blue, size: 20),
                                Text(' Search Item (F8)'),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.cyan[50],
                                border: Border.all(color: Colors.cyan),
                              ),
                              child: const Text(
                                'Exclusive Total',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (items.isNotEmpty) ...[
                              Text('Code: ${items[1].code}', style: const TextStyle(fontSize: 12)),
                              Text('Item Name: ${items[1].name}', style: const TextStyle(fontSize: 12)),
                            ],
                          ],
                        ),
                      ),

                      // Summary section
                      Container(
                        color: Colors.white,
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.cyan[100],
                                border: Border.all(color: Colors.cyan),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Item Total', style: TextStyle(fontWeight: FontWeight.bold)),
                                  Text('${totalAmount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.cyan[100],
                                border: Border.all(color: Colors.cyan),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Discount'),
                                  Text(''),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.cyan[100],
                                border: Border.all(color: Colors.cyan),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Round Off:'),
                                  Text(''),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      // Total amount section
                      Container(
                        padding: const EdgeInsets.all(16),
                        color: Colors.black,
                        child: Column(
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Total Amount', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Text('${totalAmount.toStringAsFixed(2)}',
                                style: const TextStyle(color: Colors.green, fontSize: 32, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),

                      // Payment buttons
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 40,
                              color: Colors.red,
                              child: const Center(
                                child: Text('Tendered', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 40,
                              color: Colors.red,
                              child: const Center(
                                child: Text('Balance', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom toolbar
          Container(
            height: 80,
            color: Colors.grey[300],
            child: Row(
              children: [
                _buildBottomButton(Icons.add, 'Add New Item (F9)', Colors.green),
                _buildBottomButton(Icons.edit, 'Change Qty (F11)', Colors.blue),
                _buildBottomButton(Icons.attach_money, 'Change Rate (F4)', Colors.orange),
                _buildBottomButton(Icons.delete, 'Remove Item (DEL)', Colors.red),
                _buildBottomButton(Icons.percent, 'Discount (F5)', Colors.purple),
                _buildBottomButton(Icons.credit_card, 'Credit (F1)', Colors.blue, isActive: true),
                _buildBottomButton(Icons.money, 'Cash(F2)', Colors.green),
                _buildBottomButton(Icons.credit_card, 'Credit Card(F3)', Colors.cyan),
              ],
            ),
          ),

          // Bottom status bar
          Container(
            height: 40,
            color: const Color(0xFF424242),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text('Invoice No.: ', style: TextStyle(color: Colors.white)),
                const Text('Sale Date: 13/03/2024', style: TextStyle(color: Colors.white)),
                const SizedBox(width: 20),
                const Text('Counter: 1', style: TextStyle(color: Colors.white)),
                const SizedBox(width: 20),
                const Text('Cashier: STAFF', style: TextStyle(color: Colors.white)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text('Create New Item...', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbarButton(IconData icon, String tooltip, Color color) {
    return Expanded(
      child: InkWell(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              Text(tooltip.split(' ')[0], style: const TextStyle(fontSize: 8)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton(IconData icon, String text, Color color, {bool isActive = false}) {
    return Expanded(
      child: InkWell(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? Colors.blue : Colors.transparent,
            border: Border.all(color: Colors.grey),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: isActive ? Colors.white : color, size: 24),
              Text(text, style: TextStyle(
                color: isActive ? Colors.white : Colors.black,
                fontSize: 10,
              ), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}