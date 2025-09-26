import 'package:flutter/material.dart';



class SalesReportScreen extends StatefulWidget {
  @override
  _SalesReportScreenState createState() => _SalesReportScreenState();
}

class _SalesReportScreenState extends State<SalesReportScreen> {
  DateTime fromDate = DateTime(2025, 8, 27);
  DateTime toDate = DateTime(2025, 8, 27);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(33, 55, 70, 1.0),
        automaticallyImplyLeading: false,
        elevation: 0,
        shadowColor: Colors.black26,
        surfaceTintColor: Colors.transparent,
        title: Row(
          children: [
            Icon(Icons.description, color: const Color(0xFF666666), size: 16),
            SizedBox(width: 8),
            Text(
              'Sales Report Summary',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.minimize, color: Colors.white, size:32),
            onPressed: () {},
            splashRadius: 20,
          ),
          IconButton(
            icon: Icon(Icons.crop_square_outlined, color: const Color(0xFF666666), size: 16),
            onPressed: () {},
            splashRadius: 20,
          ),
          IconButton(
            icon: Icon(Icons.close, color: const Color(0xFF666666), size: 18),
            onPressed: () {
              Navigator.pop(context);
            },
            splashRadius: 20,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    // From Date
                    Row(
                      children: [
                        Text(
                          'From Date:',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: const Color(0xFFBBBBBB)),
                            borderRadius: BorderRadius.circular(4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 2,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: InkWell(
                            onTap: () => _selectDate(context, true),
                            borderRadius: BorderRadius.circular(4),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              width: 110,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${fromDate.day.toString().padLeft(2, '0')}/${fromDate.month.toString().padLeft(2, '0')}/${fromDate.year}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: const Color(0xFF333333),
                                    ),
                                  ),
                                  Icon(
                                    Icons.calendar_today,
                                    size: 14,
                                    color: const Color(0xFF666666),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 16),
                    // Calendar Icon Button
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        border: Border.all(color: const Color(0xFFBBBBBB)),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.calendar_today,
                          size: 16,
                          color: const Color(0xFF4A90E2),
                        ),
                        onPressed: () {},
                        padding: EdgeInsets.all(6),
                        constraints: BoxConstraints(minWidth: 32, minHeight: 32),
                      ),
                    ),
                    SizedBox(width: 16),
                    // To Date
                    Row(
                      children: [
                        Text(
                          'To Date:',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color:  Colors.black,
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: const Color(0xFFBBBBBB)),
                            borderRadius: BorderRadius.circular(4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 2,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: InkWell(
                            onTap: () => _selectDate(context, false),
                            borderRadius: BorderRadius.circular(4),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              width: 110,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${toDate.day.toString().padLeft(2, '0')}/${toDate.month.toString().padLeft(2, '0')}/${toDate.year}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: const Color(0xFF333333),
                                    ),
                                  ),
                                  Icon(
                                    Icons.calendar_today,
                                    size: 14,
                                    color: const Color(0xFF666666),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 20),
                    // Action Buttons
                    Row(
                      children: [
                        _buildActionButton1(
                          imagePath: 'assets/images/p4real.png',
                          label: 'Search',
                          onPressed: () {},
                        ),
                        SizedBox(width: 8),
                        _buildActionButton1(
                          imagePath: 'assets/images/z2.png',
                          label: 'Print Preview',
                          onPressed: () {},
                        ),
                      ],
                    )

                  ],

                ),
              ],
            ),
          ),
          // Table Header
          Container(
            decoration: BoxDecoration(
            color:Colors.grey.shade900,
              // gradient: LinearGradient(
              //   begin: Alignment.topCenter,
              //   end: Alignment.bottomCenter,
              //   colors: [
              //     const Color(0xFFF1F3F4),
              //     const Color(0xFFE8EAED),
              //   ],
              // ),
              border: Border(
                top: BorderSide(color: Colors.black),
                bottom: BorderSide(color: const Color(0xFFDDDDDD)),
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowHeight: 30,
                headingRowColor: MaterialStateProperty.all(Colors.white), // background color
                dataRowColor: MaterialStateProperty.all(Colors.grey),
                dataRowHeight: 0, // Hide data rows for now
                columnSpacing: 20,
                headingTextStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  letterSpacing: 0.3,
                ),
                columns: [
                  DataColumn(
                    label: SizedBox(
                      width: 100, // set fixed width
                      child: Text('Date', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Item Total', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 100,
                      child: Text('Discount', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Sub Total', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 100,
                      child: Text('Taxable', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Tax Total', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 130,
                      child: Text('Non Taxable', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 130,
                      child: Text('Sales Value', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Net Total', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 100,
                      child: Text('RoundOff', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 150,
                      child: Text('Tot Aft RoundOff', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Cash Sales', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Card Sales', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Credit Sales', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  DataColumn(
                    label: SizedBox(
                      width: 120,
                      child: Text('Advance', style: TextStyle(color: Colors.black)),
                    ),
                  ),
                ],
                rows: [], // Empty for now - no data shown in the image
              ),
            ),
          ),
          // Empty content area
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFF5F5F5),
                    const Color(0xFFE8E8E8),
                  ],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.table_chart_outlined,
                      size: 48,
                      color: const Color(0xFFBBBBBB),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'No data to display',
                      style: TextStyle(
                        color: const Color(0xFF777777),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Select a date range and click Search to view sales data',
                      style: TextStyle(
                        color: const Color(0xFF999999),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildActionButton1({
    String? imagePath, // optional image
    IconData? icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200],
        foregroundColor: Colors.black,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      onPressed: onPressed,
      child: Row(
        children: [
          if (imagePath != null)
            Image.asset(
              imagePath,
              width: 40,
              height: 40,
            )
          else if (icon != null)
            Icon(
              icon,
              size: 20,
            ),
          SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            const Color(0xFFF8F9FA),
          ],
        ),
        border: Border.all(color: const Color(0xFFBBBBBB)),
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: label == 'Search'
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFF2196F3),
                ),
                SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF333333),
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, bool isFromDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isFromDate ? fromDate : toDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isFromDate) {
          fromDate = picked;
        } else {
          toDate = picked;
        }
      });
    }
  }
}