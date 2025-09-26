import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';


import 'package:xml/xml.dart' as xml;



import 'package:pdf/pdf.dart';
import 'dart:math';
import 'package:pdf/widgets.dart' as pw;


import 'package:flutter/material.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late ScrollController _scrollController;
  double _scrollOffset = 0.0;
  int _selectedTabIndex = 0;
  late final key;
  late final iv;
  late String databaseName = '';
  late String server = '';
  late String username = '';

  late String password = '';

  final TextEditingController _serverController = TextEditingController();
  final TextEditingController _databaseNameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final List<List<String>> tableData = [
    ['Header 1', 'Header 2', 'Header 3'],
    ['Data 1', 'Data 2', 'Data 3'],
    ['Data 4', 'Data 5', 'Data 6'],
    // Add more rows as needed
  ];
  List<String> tabs = [
    'Company Information',
    'Slip Printing',
    'Printer Settings',
    'Password',
    'Data Backup',
    'Menu',
    'Table Settings',
    'Other Settings',
    'Delivery Box Settings',
    'Data Email',
    'Acounts Default',
    'Tablet',
    'X-Y Reports'
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    handleDetails();
    //zReportService = ZReportService();
    // _load();
    //  startCheckingZReport();

    // key = generateRandomKey(32); // Replace 32 with desired key length in bytes

    // iv = generateRandomKey(16); // Replace 16 with desired IV length in bytes

    //
    // saveKeys(iv, key);
  }



  Future<void> sendZReportData() async {
    final zReportData = {
      "data": "Sample ZReport data",
      "timestamp": DateTime.now().toIso8601String(),
    };


    // channel1!.sink.add(jsonEncode(zReportData));
  }

  void startCheckingZReport() {
    // _timer = Timer.periodic(Duration(seconds: 10), (timer) {
    //ZReportService();
    // });
  }


  // final WebSocketChannel channel = IOWebSocketChannel.connect(
  //   Uri.parse("ws://192.168.1.4:8000/ws/zreport/"),
  // );



  Future _printZRepotUSBAndroid() async {
    List<pw.Widget> paymentRows = []; // Create a list to store the rows

    paymentModes.forEach((key, value) {
      // Check if the value is greater than 0
      if (value > 0) {
        // Add each row to the list
        paymentRows.add(
          pw.Row(
            children: [
              pw.Expanded(
                  flex: 7,
                  child: pw.Text('$key:')), // Use the payment method name
              pw.Expanded(
                  flex: 2,
                  child: pw.Text('0')), // Placeholder for an extra value
              pw.Expanded(
                flex: 3,
                child: pw.Text(
                  value.toStringAsFixed(
                      currencyDecimal), // Format value with decimal places
                  textAlign: pw.TextAlign.right,
                ),
              ),
            ],
          ),
        );
      }
    });

// Now you can use `paymentRows` to display all the rows in your document

    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        build: (pw.Context context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(10),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Logo or Branding

                // pw.SizedBox(height: 10.0),

                // Heading (Take Away or Dine In)
                pw.Container(
                  height: 40,
                  child: pw.Center(
                    child: pw.Text(
                      (orderType == 'TakeAway')
                          ? 'Take Away'
                          : (orderType == 'DineIn')
                          ? 'Dine In'
                          : '',
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 20.0,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // pw.SizedBox(height: 10.0),

                // Slip Header
                pw.Center(
                  child: pw.Text(
                    slipHeader,
                    style: pw.TextStyle(
                      fontSize: 16.0,
                      fontWeight: pw.FontWeight.bold,
                    ),
                    textAlign: pw.TextAlign.center,
                  ),
                ),

                //   pw.SizedBox(height: 5.0),

                // Slip Sub Headers
                pw.Wrap(
                  children: slipSubHeaders
                      .map(
                        (subHeader) => pw.Text(
                      subHeader,
                      style: pw.TextStyle(
                        fontSize: 14.0,
                      ),
                      textAlign: pw.TextAlign.center,
                    ),
                  )
                      .toList(),
                ),

                pw.Divider(),

                // Z Report Title
                pw.Center(
                  child: pw.Text(
                    'Z Report',
                    style: pw.TextStyle(
                      fontSize: 16.0,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),

                //   pw.SizedBox(height: 5.0),

                // Outlet Information
                pw.Text(
                  'Outlet: $outlet',
                  style: pw.TextStyle(
                    fontSize: 14.0,
                  ),
                  textAlign: pw.TextAlign.center,
                ),

                pw.Divider(),

                // Sale Date
                pw.Text(
                  'Sale Date: $sDate',
                  style: pw.TextStyle(
                    fontSize: 10.0,
                  ),
                ),

                // pw.SizedBox(height: 20.0),
                pw.Text(
                  'Print Date: ' + formattedDate.toString(),
                  style: pw.TextStyle(
                    fontSize: 10.0,
                  ),
                ),

                // User
                pw.Text(
                  'User: ' + storedUsername,
                  style: pw.TextStyle(
                    fontSize: 14.0,
                  ),
                ),

                pw.Divider(),

                // Transaction Details
                pw.Text(
                  'First Trans: ' + formattedDate.toString(),
                  style: pw.TextStyle(
                    fontSize: 10.0,
                  ),
                ),
                pw.Text(
                  'Last Trans: ' + formattedDate.toString(),
                  style: pw.TextStyle(
                    fontSize: 10.0,
                  ),
                ),
                pw.Text(
                  'Total Trans: ' + totalnum.toString(),
                  style: pw.TextStyle(
                    fontSize: 14.0,
                  ),
                ),
                pw.Text(
                  'No. of guest:',
                  style: pw.TextStyle(
                    fontSize: 14.0,
                  ),
                ),

                pw.Divider(),

                pw.SizedBox(height: 3.0),
                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Opening Balance:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        openingBalance.toString(),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Text('Sales Value:', style: pw.TextStyle(fontSize: 14.0)),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Sub Total:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        subTotal.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Discount:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        discount.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Sales Total:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Credit Sales:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Total:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Taxable Value:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('VAT Total:')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),
                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Total :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(
                        flex: 7, child: pw.Text('Credit Collections :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                        flex: 3,
                        child: pw.Text('', textAlign: pw.TextAlign.right)),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Cash :')),
                    pw.Expanded(flex: 2, child: pw.Text('0')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Card :')),
                    pw.Expanded(flex: 2, child: pw.Text('0')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Total :')),
                    pw.Expanded(flex: 2, child: pw.Text('0')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Payment Value :')),
                    pw.Expanded(flex: 2, child: pw.Text('0')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                // pw.Row(
                //   children: [
                //     pw.Expanded(flex: 7, child: pw.Text('Cash')),
                //     pw.Expanded(flex: 2, child: pw.Text(totalnum.toString())),
                //     pw.Expanded(
                //       flex: 3,
                //       child: pw.Text(
                //         cashTotal.toString(),
                //         textAlign: pw.TextAlign.right,
                //       ),
                //     ),
                //   ],
                // ),
                //
                // pw.Row(
                //   children: [
                //     pw.Expanded(flex: 7, child: pw.Text('Visa :')),
                //     pw.Expanded(flex: 2, child: pw.Text('0')),
                //     pw.Expanded(
                //       flex: 3,
                //       child: pw.Text(
                //         visacardtotal.toStringAsFixed(currencyDecimal),
                //         textAlign: pw.TextAlign.right,
                //       ),
                //     ),
                //   ],
                // ),
                //
                // pw.Row(
                //   children: [
                //     pw.Expanded(flex: 7, child: pw.Text('Master :')),
                //     pw.Expanded(flex: 2, child: pw.Text('0')),
                //     pw.Expanded(
                //       flex: 3,
                //       child: pw.Text(
                //         mastercardtotal.toStringAsFixed(currencyDecimal),
                //         textAlign: pw.TextAlign.right,
                //       ),
                //     ),
                //   ],
                // ),

                ...paymentRows,

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Credit Collect :')),
                    pw.Expanded(flex: 2, child: pw.Text('0')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Total :')),
                    pw.Expanded(flex: 2, child: pw.Text(totalnum.toString())),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Sales Type :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Dine In :')),
                    pw.Expanded(
                        flex: 2, child: pw.Text(dineInTotal.toString())),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        dineInTotalRate.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Take Away :')),
                    pw.Expanded(
                        flex: 2, child: pw.Text(takeAwayTotal.toString())),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        takeAwayTotalRate.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Delivery :')),
                    pw.Expanded(
                        flex: 2, child: pw.Text(deliveryTotal.toString())),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        deliveryTotalRate.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Online :')),
                    pw.Expanded(
                        flex: 2, child: pw.Text(onlineTotal.toString())),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        onlineTotalRate.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Total :')),
                    pw.Expanded(flex: 2, child: pw.Text(totalnum.toString())),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Cashout :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Opening Balance :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        openingBalance.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Cash Sales :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Cash Collections :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Cashout :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        total.toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Expense Total :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Cash Purchase :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        '0.00',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),

                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Total Cashout :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                      flex: 3,
                      child: pw.Text(
                        (total +
                            openingBalance +
                            cashCollection -
                            expenses -
                            cashPurchase)
                            .toStringAsFixed(currencyDecimal),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                pw.Divider(),
                // pw.Row(
                //   children: [
                //     pw.Expanded(flex: 7, child: pw.Text('Itemwise Sales :')),
                //     pw.Expanded(flex: 2, child: pw.Text('')),
                //     pw.Expanded(
                //         flex: 3,
                //         child: pw.Text('', textAlign: pw.TextAlign.right)),
                //   ],
                // ),
                // pw.Divider(),
                // // Loop through groupedItemsList
                // for (final item in groupedItemsList)
                //   pw.Row(
                //     children: [
                //       pw.Expanded(flex: 7, child: pw.Text(item['ItemName'])),
                //       pw.Expanded(
                //           flex: 2,
                //           child: pw.Text(item['TotalQty'].toInt().toString())),
                //       pw.Expanded(
                //         flex: 3,
                //         child: pw.Text(
                //             item['TotalRate'].toStringAsFixed(currencyDecimal),
                //             textAlign: pw.TextAlign.right),
                //       ),
                //     ],
                //   ),
                // pw.Divider(),

                // Departmentwise Sales Section
                pw.Row(
                  children: [
                    pw.Expanded(
                        flex: 7, child: pw.Text('Departmentwise Sales  :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                        flex: 3,
                        child: pw.Text('', textAlign: pw.TextAlign.right)),
                  ],
                ),
                pw.Divider(),
                // Loop through departmentTotalList
                for (final dep in departmentTotalList)
                  pw.Row(
                    children: [
                      pw.Expanded(flex: 7, child: pw.Text(dep['Department'])),
                      pw.Expanded(
                          flex: 2,
                          child: pw.Text(dep['TotalQty'].toInt().toString())),
                      pw.Expanded(
                        flex: 3,
                        child: pw.Text(
                            dep['TotalRate'].toStringAsFixed(currencyDecimal),
                            textAlign: pw.TextAlign.right),
                      ),
                    ],
                  ),
                pw.Divider(),

                // Online Provider Section
                pw.Row(
                  children: [
                    pw.Expanded(flex: 7, child: pw.Text('Online Provider  :')),
                    pw.Expanded(flex: 2, child: pw.Text('')),
                    pw.Expanded(
                        flex: 3,
                        child: pw.Text('', textAlign: pw.TextAlign.right)),
                  ],
                ),
                pw.Divider(),
                // Loop through totalRateByProvider
                for (final pro in totalRateByProvider)
                  pw.Row(
                    children: [
                      pw.Expanded(flex: 7, child: pw.Text(pro['Provider']!)),
                      pw.Expanded(flex: 2, child: pw.Text(pro['TotalOrders']!)),
                      pw.Expanded(
                        flex: 3,
                        child: pw.Text(pro['TotalRate'].toString(),
                            textAlign: pw.TextAlign.right),
                      ),
                    ],
                  ),
                pw.Divider(),

                // Footer with Thank You Note
              ],
            ),
          );
        },
      ),
    );
    // if(Platform.isWindows) {
    // final output = await getTemporaryDirectory();
    // final file = File('${output.path}/report.pdf');

    // await file.writeAsBytes(await pdf.save());
    // List<int> pdfBytes = await file.readAsBytes();

    // Send the file to Django
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    //
    // // Get the company_id from SharedPreferences
    // String? companyId = prefs.getString('company_id');

    //sDate='31 January 2025';


    // if (companyId != null) {
    //   // await apiService.sendPdfToDjango(file, sDate, companyId!);
    //   String base64Pdf = base64Encode(pdfBytes);
    //
    //   // Create a dictionary with PDF data and other fields
    //   final zReportData = {
    //     "report_data": base64Pdf, // PDF file as Base64
    //     "company_id": companyId,
    //     "sale_date": sDate
    //   };
    //   channel1!.sink.add(jsonEncode(zReportData));
    // }
    // try {
    //   // final pdfPrinter =
    //   // Printer(name: selectedInvoicePrinter, url: selectedInvoicePrinter);

    //   // final pdfPrinter = Printer(
    //   //     name: selectedInvoicePrinterDetails!['name'],
    //   //     url: selectedInvoicePrinterDetails!['name']);
    //   final pdfPrinter = Printer(
    //       name: 'USB Printer Port',
    //       url: 'USB Printer Port');
    //

    //   //  if (allowInvoicePrinter == true) {
    //   await Printing.directPrintPdf(
    //     printer: pdfPrinter,
    //     // printer: , // Change this to your desired printer type
    //     onLayout: (PdfPageFormat format) async => pdf.save(),
    //   );
    //   // } else {
    //   //   showValidationModal(context);
    //   // }
    //   // final pdfBytes = await pdf.save();
    //   // await Printing.layoutPdf(
    //   //   onLayout: (PdfPageFormat format) => pdfBytes,
    //   //
    //   // );
    // } catch (e) {

    // }
  }

  late String orderType = '';
  int totalnum = 0;
  bool standAlone = true;
  String _deviceType = '';


  String storedUsername = '';
  String formattedDate = '';


  int dineInTotal = 0;
  double dineInTotalRate = 0;
  int takeAwayTotal = 0;
  double takeAwayTotalRate = 0;
  int onlineTotal = 0;
  double onlineTotalRate = 0;
  int deliveryTotal = 0;
  double deliveryTotalRate = 0;
  int dineInTotal1 = 0;
  double dineInTotalRate1 = 0;
  int takeAwayTotal1 = 0;
  double takeAwayTotalRate1 = 0;
  int onlineTotal1 = 0;
  double onlineTotalRate1 = 0;

  int dineInTotalNotPaid = 0;
  double dineInTotalRateNotPaid = 0;
  int takeAwayTotalNotPaid = 0;
  double takeAwayTotalRateNotPaid = 0;
  int onlineTotalNotPaid = 0;
  double onlineTotalRateNotPaid = 0;
  int deliveryTotalNotPaid = 0;
  double deliveryTotalRateNotPaid = 0;
  int deliveryTotalNotPaid1 = 0;
  double deliveryTotalRateNotPaid1 = 0;
  int dineInTotalNotPaid1 = 0;
  double dineInTotalRateNotPaid1 = 0;
  int takeAwayTotalNotPaid1 = 0;
  double takeAwayTotalRateNotPaid1 = 0;
  int onlineTotalNotPaid1 = 0;
  double onlineTotalRateNotPaid1 = 0;
  double cashTotal = 0;
  double visacardtotal = 0;
  double mastercardtotal = 0;
  int deliveryTotal1 = 0;
  double deliveryTotalRate1 = 0;
  var cashCollection = 0.000;
  var expenses = 0.000;
  var cashPurchase = 0.000;
  var settingsDetails;
  String outlet = '';
  String selectedKOTPrinter = '';
  String selectedInvoicePrinter = '';
  bool allowInvoicePrinter = true;
  bool allowKOTPrinter = true;
  String slipHeader = '';
  String slipFooter = '';
  String slipFooter1 = '';
  String gstIn = '';
  String fassaiNo = '';
  List<String> slipSubHeaders = [];
  List<String> slipFooters = [];
  late int currencyDecimal = 2;
  // late ZReportService zReportService;



  var saleDate;
  var openTime;
  var openingBalance = 0.0;
  var sDate;
  TextEditingController _saleDateController = TextEditingController();
  TextEditingController _openTimeController = TextEditingController();
  TextEditingController _SaleStatusDateController = TextEditingController();
  List<Map<String, String>> totalRateByProvider = [];
  Map<String, double> paymentModes = {};





  double total = 0;
  double total1 = 0;
  double subTotal = 0;
  double subTotal1 = 0;
  double discount = 0;
  double discount1 = 0;

  double totalNotPaid = 0;
  double totalNotPaid1 = 0;
  double subTotalNotPaid = 0;
  double subTotalNotPaid1 = 0;
  double discountNotPaid = 0;
  double discountNotPaid1 = 0;


  Map<String, dynamic> groupedItems = {};
  List<Map<String, dynamic>> groupedItemsList = [];
  List<Map<String, dynamic>> departmentTotalList = [];


  void saveKeys(List<int> iv, List<int> key) {
    final ivBase64 = base64Encode(iv);
    final keyBase64 = base64Encode(key);

    final file = File('keys.txt');

    try {
      file.writeAsStringSync('iv:$ivBase64\nkey:$keyBase64');
    } catch (e) {
      // Handle the exception/error appropriately
    }
  }

  Uint8List? retrieveIv() {
    final file = File('keys.txt');

    try {
      final content = file.readAsStringSync();
      final ivBase64 = content.split('iv:').last.split('\n').first.trim();
      final iv = base64Decode(ivBase64);
      return iv;
    } catch (e) {
      // Handle the exception/error appropriately
      return null;
    }
  }

  Uint8List? retrieveKey() {
    final file = File('keys.txt');

    try {
      final content = file.readAsStringSync();
      final keyBase64 = content.split('key:').last.trim();
      final key = base64Decode(keyBase64);
      return key;
    } catch (e) {
      // Handle the exception/error appropriately
      return null;
    }
  }

  void handleDetails() {
    //retrieveDetailsFromPak();
  }


  //
  // void retrieveDetailsFromPak() {
  //   final file = File('config.pak');
  //
  //   if (file.existsSync()) {
  //     final xmlString = file.readAsStringSync();
  //     final xmlDocument = XmlDocument.parse(xmlString);
  //     final encryptedElements = xmlDocument.findAllElements('encryptedData');
  //
  //     if (encryptedElements.isNotEmpty) {
  //       final encryptedElement = encryptedElements.first;
  //
  //       final encryptedBase64 = encryptedElement.text;
  //
  //       final encryptedJsonBytes = base64Decode(encryptedBase64);
  //
  //       final key =
  //           retrieveKey(); // Replace 32 with desired key length in bytes
  //
  //       final iv = retrieveIv(); // Replace 16 with desired IV length in bytes
  //
  //       final decryptedJsonString = decryptAES(encryptedJsonBytes, key!, iv!);
  //       final decryptedJsonMap = jsonDecode(decryptedJsonString);
  //       // Access the decrypted JSON data here and perform any desired operations
  //
  //       // Extracting elements from decrypted JSON
  //       final configuration = decryptedJsonMap['configuration'];
  //       final database = configuration['database'];
  //       server = database['server'];
  //       databaseName = database['databaseName'];
  //       username = database['username'];
  //       password = database['password'];
  //       DatabaseConfig.server = server;
  //       DatabaseConfig.databaseName = databaseName;
  //       DatabaseConfig.username = username;
  //       DatabaseConfig.password = password;
  //       _serverController.text = server;
  //       _databaseNameController.text = databaseName;
  //       _usernameController.text = username;
  //       _passwordController.text = password;
  //
  //       final api = configuration['api'];
  //       final baseUrl = api['baseUrl'];
  //       final apiKey = api['apiKey'];
  //
  //       final printer = configuration['printer'];
  //       final printer1 = printer['printer1'];
  //       final kitchenPrinter = printer['KitchenPrinter'];
  //       final invoicePrinter = printer['InvoicePrinter'];
  //       final salesOrderPrinter = printer['SalesOrderPrinter'];
  //       // final allowKitchenPrintOnInvoice = printer['AllowKitchenPrintOnInvoice'];
  //
  //       final display = configuration['display'];
  //       final displaypanel = display['DisplayPanel'];
  //
  //       final POS = configuration['POS'];
  //       final posdevice = POS['POSdevice'];
  //
  //       final Port = configuration['Port'];
  //       final port = Port['port'];
  //
  //       final Weight = configuration['Weight'];
  //       final weightcodelen = Weight['weightcodelen'];
  //       final weightpricelen = Weight['weightpricelen'];
  //       final weightprefix = Weight['weightprefix'];
  //       final weightstatus = Weight['weightstatus'];
  //
  //       // Access the extracted elements and perform any desired operations
  //     }
  //   }
  // }
  //
  // void fetchButtonPress() {
  //   MyApiService apiFunctions = MyApiService();
  //   String parameter = 'your_parameter_value';
  //
  //   apiFunctions.fetchData(parameter).then((data) {
  //     // Process the fetched data
  //   }).catchError((error) {
  //     // Handle the error
  //   });
  // }

  // void deleteButtonPress() {
  //   MyApiService apiFunctions = MyApiService();
  //   int id = 1;
  //
  //   apiFunctions.deleteData(id).then((data) {
  //     // Process the fetched data
  //   }).catchError((error) {
  //     // Handle the error
  //   });
  // }
  //
  // void CreateButtonPress() {
  //   MyApiService apiFunctions = MyApiService();
  //   Map<String, dynamic> values = {
  //     'key1': 'value1',
  //     'key2': 123,
  //     'key3': true,
  //   };
  //
  //   apiFunctions.createData(values).then((data) {
  //     // Process the fetched data
  //   }).catchError((error) {
  //     // Handle the error
  //   });
  // }
  //
  // void UpdateButtonPress() {
  //   MyApiService apiFunctions = MyApiService();
  //   int id = 1;
  //   Map<String, dynamic> values = {
  //     'key1': 'value1',
  //     'key2': 123,
  //     'key3': true,
  //   };
  //
  //   apiFunctions.updateData(id, values).then((data) {}).catchError((error) {
  //     // Handle the error
  //   });
  // }



  @override
  void dispose() {
    _scrollController.dispose();
    // channel?.sink.close();

    // _timer?.cancel();
    // Ensure cleanup when widget is disposed
    super.dispose();
  }

  void scrollTo(double offset) {
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: const Text("Settings"),
      ),
      body: Column(
        children: [
          Row(
            children: [
              _buildButton('Settings'),
              _buildButton('Backup Data'),
              _buildButton('Set Database'),
              _buildButton('Users'),
            ],
          ),
          Row(
            children: [
              _buildButton('Cash Counter Tasks'),
              _buildButton('Schedule Data Backup'),
              // _buildButton('Item Excel Upload'),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              _buildButton('System Info'),

            ],
          ),

        ],
      ),
    );
  }

  showClearDBModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 430,
            width: 580,
            color: Colors.grey[700],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: Text(
                          'Elixir POS',
                          style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 365,
                            width: 555,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Container(
                                // height: 362,
                                // width: 552,

                                // color: Colors.grey[200],
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Spacer(),
                                    const Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Are you Sure?',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                    // Spacer(),
                                    const SizedBox(height: 150),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 25.0),
                                          child: Container(
                                            height: 50,
                                            width: 250,
                                            //  color: Colors.black38,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.grey,
                                                  Colors.black54
                                                ],
                                                stops: [0.35, 1.0],
                                              ),
                                              //borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: TextButton(
                                              onPressed: () async {

                                              },
                                              child: const Text(
                                                'YES',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 25.0),
                                          child: Container(
                                            height: 50,
                                            width: 250,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.grey,
                                                  Colors.black54
                                                ],
                                                stops: [0.35, 1.0],
                                              ),
                                              //borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: TextButton(
                                              onPressed: () {
                                                // TODO: Implement button logic
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text(
                                                'NO',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  showSuccessFailureDBModal(context, String message) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 430,
            width: 580,
            color: Colors.grey[700],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: Text(
                          'Elixir POS',
                          style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 365,
                            width: 555,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Container(
                                // height: 362,
                                // width: 552,

                                // color: Colors.grey[200],
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Spacer(),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          message,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                    // Spacer(),
                                    const SizedBox(height: 150),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 25.0),
                                          child: Container(
                                            height: 50,
                                            width: 250,
                                            //  color: Colors.black38,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.grey,
                                                  Colors.black54
                                                ],
                                                stops: [0.35, 1.0],
                                              ),
                                              //borderRadius: BorderRadius.circular(8.0),
                                            ),
                                            child: TextButton(
                                              onPressed: () async {
                                                // TODO: Implement button logic
                                                // DBHelper dbHelper = DBHelper();
                                                // await dbHelper.clearDatabase();
                                                Navigator.of(context).pop();
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text(
                                                'OK',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildButton(String value) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E3D5C),
          border: Border.all(
            color: Colors.white,
            width: 1.0,
          ),
        ),
        width: 180.0,
        height: 50.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.note,
              color: Colors.grey[300],
            ),
            MaterialButton(
              onPressed: () async {

                //   Navigator.push(
                //     context,
                //     MaterialPageRoute(builder: (context) => const BackOfficeScreen()),
                //   );
              },
              child: Text(value,
                  style: TextStyle(fontSize: 12.0, color: Colors.grey[300])),
            ),
          ],
        ),
      ),
    );
  }

  _showFullModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 650,
            width: 700,
            color: Colors.grey[200],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: const Text(
                    'Settings',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  height: 50,
                  color: const Color.fromRGBO(33, 55, 70, 1.0),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(
                      child: Text(
                        'Settings',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 550,
                    width: 685,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                      color: Colors.white,
                    ),
                    child: DefaultTabController(
                      length: tabs.length,
                      child: Column(
                        children: [
                          Center(
                            child: Container(
                              height: 28,
                              width: MediaQuery.sizeOf(context).width,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      controller: _scrollController,
                                      child: TabBar(
                                        // indicator: CustomTabIndicator(),
                                        labelColor: Colors.black,
                                        unselectedLabelColor: Colors.black,
                                        isScrollable: true,
                                        tabs:
                                        List.generate(tabs.length, (index) {
                                          return Container(
                                            child: Tab(
                                              child: Text(
                                                tabs[index],
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: IconButton(
                                      icon: const Icon(Icons.arrow_left),
                                      onPressed: () {
                                        _scrollController.animateTo(
                                          _scrollController.offset - 50,
                                          curve: Curves.easeInOut,
                                          duration:
                                          const Duration(milliseconds: 300),
                                        );
                                      },
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: IconButton(
                                      icon: const Icon(Icons.arrow_right),
                                      onPressed: () {
                                        _scrollController.animateTo(
                                          _scrollController.offset + 50,
                                          curve: Curves.easeInOut,
                                          duration:
                                          const Duration(milliseconds: 300),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [

                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showBackUpModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 180,
            width: 400,
            color: Colors.grey[200],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppBar(
                  title: const Text(
                    'Elixir POS',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Expanded(
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.lightBlue,
                                radius: 20,
                                child: Icon(
                                  Icons.warning,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Backup Finished on E:/RestuarantPOS/databackup/26-05-2023.bak',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: 10),
                              Text(
                                'Do you want to open backup folder?',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                color: Colors.grey,
                                child: TextButton(
                                  onPressed: () {
                                    // Action for "Yes" button
                                  },
                                  child: const Text(
                                    'Yes',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                color: Colors.grey,
                                child: TextButton(
                                  onPressed: () {
                                    // Action for "No" button
                                  },
                                  child: const Text(
                                    'No',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showSheduleBackUpModal(context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 120,
            width: 200,
            color: Colors.grey[200],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppBar(
                  title: const Text(
                    'Schedule Database Backup Task',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Expanded(
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Repeat Back Up Every',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Container(
                                  color: Colors.grey[300],
                                  height: 20,
                                  child: DropdownButton<String>(
                                    underline: Container(),
                                    value: '2',
                                    onChanged: (String? newValue) {
                                      // Handle dropdown value changes here
                                    },
                                    items: <String>[
                                      '2',
                                      '3',
                                    ].map<DropdownMenuItem<String>>(
                                            (String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          );
                                        }).toList(),
                                  ),
                                  // Pushes the DropdownButton to the end
                                ),
                              ),
                              const Text(
                                'Hours',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  color: Colors.grey[200],
                                  child: TextButton(
                                    onPressed: () {
                                      // Action for "Yes" button
                                    },
                                    child: const Text(
                                      'Create Task',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showDatabaseModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.77,
            width: MediaQuery.sizeOf(context).width * 0.4,
            color: Colors.grey[200],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppBar(
                  title: const Text(
                    'Data Connection',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const SizedBox(
                                width: 100,
                                //color: Colors.grey[200],
                                child: Padding(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Text(
                                    'Server name',
                                    //overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 4.0),
                                  child: Container(
                                    height: 20,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.white,
                                    ),
                                    // width:150,
                                    child: Padding(
                                      padding:
                                      const EdgeInsets.only(bottom: 4.0),
                                      child: TextField(
                                        controller: _serverController,
                                        decoration: const InputDecoration(
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Colors.transparent),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Colors.transparent),
                                          ),
                                        ),
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const SizedBox(
                                width: 100,
                                child: Padding(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Text(
                                    'Authentication',
                                    style: TextStyle(
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: Container(
                                    color: Colors.grey[300],
                                    height: 20,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: DropdownButton<String>(
                                            underline: Container(),
                                            alignment: Alignment.centerRight,
                                            value: 'Sql Server Connection',
                                            onChanged: (String? newValue) {
                                              // Handle dropdown value changes here
                                            },
                                            items: <String>[
                                              'Sql Server Connection',
                                            ].map<DropdownMenuItem<String>>(
                                                    (String value) {
                                                  return DropdownMenuItem<String>(
                                                    value: value,
                                                    child: Text(value,
                                                        style: TextStyle(
                                                            fontSize: 10,
                                                            fontWeight:
                                                            FontWeight.w500)),
                                                  );
                                                }).toList(),
                                          ),
                                        ),
                                        const Spacer(), // Pushes the DropdownButton to the end
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            //  mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const SizedBox(
                                width: 100,
                                //color: Colors.grey[200],
                                child: Padding(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Text(
                                    'Username',
                                    //overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 4.0),
                                  child: Container(
                                    height: 20,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.white,
                                    ),
                                    // width:150,
                                    child: Padding(
                                      padding:
                                      const EdgeInsets.only(bottom: 4.0),
                                      child: TextField(
                                        controller: _usernameController,
                                        decoration: const InputDecoration(
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Colors.transparent),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Colors.transparent),
                                          ),
                                        ),
                                        // Center the text vertically
                                        style: TextStyle(
                                          fontSize: 10.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const SizedBox(
                                width: 100,
                                //color: Colors.grey[200],
                                child: Padding(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Text(
                                    'Password',
                                    //overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 4.0),
                                  child: Container(
                                    height: 20,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.white,
                                    ),
                                    // width:150,
                                    child: TextField(
                                      controller: _passwordController,
                                      obscureText: true,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          const Padding(
                            padding: EdgeInsets.all(4.0),
                            child: Text(
                              'Connect To a Database',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Transform.scale(
                                        scale: 0.8,
                                        child: Radio(
                                            value: true,
                                            groupValue: true,
                                            onChanged: (value) {})),
                                    const Text(
                                      'Enter a database name',
                                      style: TextStyle(
                                        fontSize: 10.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 80),
                                    Transform.scale(
                                        scale: 0.8,
                                        child: Radio(
                                            value: false,
                                            groupValue: true,
                                            onChanged: (value) {})),
                                    const Text(
                                      'Attach a database file',
                                      style: TextStyle(
                                        fontSize: 10.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: Colors.grey,
                                              width: 1.0,
                                            ),
                                            //borderRadius: BorderRadius.circular(4.0),
                                          ),
                                          child: Align(
                                            alignment: Alignment.bottomRight,
                                            child: DropdownButton<String>(
                                              underline: Container(),
                                              value: databaseName,
                                              items: [
                                                DropdownMenuItem<String>(
                                                  value: databaseName,
                                                  child: Text(
                                                    databaseName,
                                                    style: TextStyle(
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                      FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                                // DropdownMenuItem<String>(
                                                //   value: 'Option 2',
                                                //   child: Text('Option 2'),
                                                // ),
                                              ],
                                              onChanged: (value) {},
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16.0),
                                      Expanded(
                                        child: Container(
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[300],
                                            border: Border.all(
                                              color: Colors.grey,
                                              width: 1.0,
                                            ),
                                          ),
                                          child: const TextField(),
                                        ),
                                      ),
                                      const SizedBox(width: 16.0),
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: Container(
                                          height: 20,
                                          width: 25,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[300],
                                            border: Border.all(
                                              color: Colors.grey,
                                              width: 1.0,
                                            ),
                                            //borderRadius: BorderRadius.circular(4.0),
                                          ),
                                          child: TextButton(
                                            onPressed: () {},
                                            child: const Text('..'),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Checkbox(
                                value: true,
                                activeColor: Colors.white,
                                onChanged: (value) {},
                              ),
                              const Text(
                                'Use Connection String',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 4.0),
                                  child: Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.grey[100],
                                    ),
                                    // width:150,
                                    child: const TextField(
                                      maxLines: 8,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Checkbox(
                                value: true,
                                activeColor: Colors.white,
                                onChanged: (value) {},
                              ),
                              const Text(
                                'Use Web API',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 4.0),
                                  child: Container(
                                    height: 20,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.white,
                                    ),
                                    // width:150,
                                    child: const TextField(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                          Row(
                            children: [
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.38,
                                child: const Divider(
                                  color: Colors
                                      .black, // Specify the color of the divider
                                  thickness:
                                  1.0, // Specify the thickness of the divider
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          // Spacer(),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    color: Colors.grey[300],
                                  ),
                                  child: TextButton(
                                    onPressed: () {

                                      // Perform action on apply button click
                                    },
                                    child: const Text(
                                      'Test Connection',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10.0,
                                      ),
                                    ),
                                    // color: Colors.blue,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    color: Colors.grey[300],
                                  ),
                                  child: TextButton(
                                    onPressed: () {

                                      // Perform action on apply button click
                                    },
                                    child: const Text(
                                      'OK',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10.0,
                                      ),
                                    ),
                                    // color: Colors.blue,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    color: Colors.grey[300],
                                  ),
                                  child: TextButton(
                                    onPressed: () {
                                      // Perform action on apply button click
                                    },
                                    child: const Text(
                                      'Cancel',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10.0,
                                      ),
                                    ),
                                    // color: Colors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showDayCloseModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: MediaQuery.sizeOf(context).height,
            width: MediaQuery.sizeOf(context).width * 0.4,
            color: Colors.grey[200],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppBar(
                  title: const Text(
                    'cash counter Closing Report',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Center(
                  child: Container(
                    //  height:MediaQuery.sizeOf(context).height,
                    color: Colors.grey[100],
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            const Text('Date:',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Container(
                                height: 25,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  color: Colors.white,
                                ),
                                child: TextFormField(
                                  // decoration: InputDecoration(
                                  //   border: OutlineInputBorder(),
                                  // ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Text('Open Time:'),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Container(
                                height: 25,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  color: Colors.white,
                                ),
                                child: TextFormField(
                                  // decoration: InputDecoration(
                                  //   border: OutlineInputBorder(),
                                  // ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Closed On:',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500)),
                                  Container(
                                    height: 25,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.white,
                                    ),
                                    child: TextFormField(
                                      // decoration: InputDecoration(
                                      //   border: OutlineInputBorder(),
                                      // ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Closed By:',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500)),
                                  Container(
                                    height: 25,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.white,
                                    ),
                                    child: TextFormField(
                                      // decoration: InputDecoration(
                                      //   border: OutlineInputBorder(),
                                      // ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text('Counter Report',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                                fontWeight: FontWeight.w500)),
                        const SizedBox(height: 10),
                        SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Container(
                            height: 350,
                            color: Colors.white,
                            child: Column(
                              children: [
                                Table(
                                  border: TableBorder.all(),
                                  //defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                                  children: const [
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(3.0),
                                            child: Text('Report'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(3.0),
                                            child: Text('Amount'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.blue,
                                        // To alternate between dark and light shades of the row's background color.
                                      ),
                                      children: [
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('Opening Balance'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('0.00'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey,
                                        // To alternate between dark and light shades of the row's background color.
                                      ),
                                      children: [
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey,
                                        // To alternate between dark and light shades of the row's background color.
                                      ),
                                      children: [
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(3.0),
                                            child: Text('Sales Value'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(3.0),
                                            child: Text(''),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey,
                                        // To alternate between dark and light shades of the row's background color.
                                      ),
                                      children: [
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('Sub Total'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('70.00'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('Discount'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('0.00'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('Service'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('0.00'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey,
                                        // To alternate between dark and light shades of the row's background color.
                                      ),
                                      children: [
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('Total Sales'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('0.0'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey,
                                        // To alternate between dark and light shades of the row's background color.
                                      ),
                                      children: [
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('VAT'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('0.0'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('Credit'),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Text('-0.0'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey,
                                        // To alternate between dark and light shades of the row's background color.
                                      ),
                                      children: [
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                        TableCell(
                                          child: SizedBox(
                                              height: 3, child: Text('')),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              height: 25,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                color: Colors.grey[200],
                              ),
                              child: TextButton(
                                onPressed: () async {
                                  // final Email email = Email(
                                  //   body: 'Email body',
                                  //   subject: 'Email subject',
                                  //   recipients: ['codes.elixir2023@gmail.com'],
                                  //   cc: ['codes.elixir2023@gmail.com'],
                                  //   bcc: ['codes.elixir2023@gmail.com'],
                                  //  // attachmentPaths: ['/path/to/attachment.zip'],
                                  //   isHTML: false,
                                  // );
                                  //
                                  // await FlutterEmailSender.send(email);
                                },
                                child: const Text('Send Report to Email',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500)),
                              ),
                            ),
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Container(
                                height: 25,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  color: Colors.grey[200],
                                ),
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text('Close Counter',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500)),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Container(
                                height: 25,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  color: Colors.grey[200],
                                ),
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text('Z Report',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500)),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Container(
                                height: 25,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  color: Colors.grey[200],
                                ),
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text('Cancel',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showPrintServerModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 450,
            width: 650,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'Print Server',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  height: 50,
                  color: const Color.fromRGBO(33, 55, 70, 1.0),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(
                      child: Text(
                        'Print Server',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          height: 320,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey,
                              width: 1.0,
                            ),
                            color: Colors.white,
                          ),
                          // First Column
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 1,
                        child: Column(
                          // Second Column (Rows)
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 45,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1.0,
                                      ),
                                      color: Colors.grey[300],
                                    ),
                                    child: TextButton(
                                      onPressed: () {},
                                      child: const Text(
                                        'Start',
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 45,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.blue,
                                        width: 1.0,
                                      ),
                                      color: Colors.grey[300],
                                    ),
                                    child: TextButton(
                                      onPressed: () {},
                                      child: const Text(
                                        'Pause',
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 45,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1.0,
                                      ),
                                      color: Colors.grey[300],
                                    ),
                                    child: TextButton(
                                      onPressed: () {},
                                      child: const Text(
                                        'Shutdown Server',
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text('Working..'),
                                ),
                              ],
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
        );
      },
    );
  }

  String? companyIdIn = '';

  _showMobileReportingModal(context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, setState) {
          return Dialog(
            child: Container(
              height: 900,
              width: 800,
              color: Colors.grey[200],
              child: Column(
                children: [
                  AppBar(
                    title: const Text(
                      'Cloud Server Bridge',
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    toolbarHeight: 25,
                    backgroundColor: Colors.white,
                    automaticallyImplyLeading: false,
                    actions: [
                      IconButton(
                        icon: const Icon(
                          Icons.minimize,
                          size: 14,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          // Dismiss the dialog
                          Navigator.of(context).pop();
                        },
                      ),
                      // IconButton(
                      //   icon: const Icon(
                      //     Icons.close,
                      //     size: 14,
                      //     color: Colors.black,
                      //   ),
                      //   onPressed: () {
                      //     Navigator.of(context).pop();
                      //   },
                      // ),
                      IconButton(
                        icon: const Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.black,
                        ),
                        onPressed: () {

                        },
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 8,
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Text(
                                    'Customer ID:',
                                    style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(
                                      width:
                                      10), // Add some spacing between the label and textbox
                                  Expanded(
                                    child: Container(
                                      height: 20,
                                      width: 300,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.blue),
                                        color: Colors.white,
                                      ),
                                      child: TextField(
                                        controller: companyIdInController,
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          // hintText: 'Enter text',
                                          contentPadding: EdgeInsets.all(8),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Text(
                                    'Customer Name:',
                                    style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(
                                      width:
                                      10), // Add some spacing between the label and textbox
                                  Expanded(
                                    child: Container(
                                      height: 20,
                                      width: 300,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        color: Colors.white,
                                      ),
                                      child: TextField(
                                        controller: customerNameController,
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          // hintText: 'Enter text',
                                          contentPadding: EdgeInsets.all(8),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    height: 60,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      color: Colors.grey[200],
                                    ),
                                    child: TextButton(
                                      onPressed: () async {


                                        if (companyData!.isNotEmpty) {
                                          setState(() {
                                            customerIdController.text =
                                            companyData!['company_id'];
                                            customerController.text =
                                            companyData!['company_name'];
                                            // if(selectedUser=="User 1"){
                                            var selectedUserData =
                                            companyData!["users"]
                                                .firstWhere(
                                                    (user) =>
                                                user["usercode"] ==
                                                    selectedUser,
                                                orElse: () => null);

                                            // Set username in the TextEditingController
                                            userNameController.text =
                                                selectedUserData?["username"] ??
                                                    "";
                                            userPasswordController.text = '';
                                            // }
                                          });
                                        } else {
                                          setState(() {
                                            customerIdController.text = '';
                                            customerController.text = '';

                                            // Set username in the TextEditingController
                                            userNameController.text = "";
                                            userPasswordController.text = '';
                                            // }
                                          });
                                        }

                                        await getMachineCode();
                                        // Perform some action when the button is pressed
                                        showCloudBridgeDialog(context);
                                      },
                                      child: Text(
                                        'Settings',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              // Container(
                              //   height: 320,
                              //   decoration: BoxDecoration(
                              //     border: Border.all(
                              //       color: Colors.grey,
                              //       width: 1.0,
                              //     ),
                              //     color: Colors.white,
                              //   ),
                              //   // First Column
                              // ),
                              StatefulBuilder(builder:
                                  (BuildContext context, StateSetter setState) {
                                // _stateSetter = setState;


                                String formatDuration(int totalSeconds) {
                                  int days = totalSeconds ~/ (24 * 3600);
                                  int hours =
                                      (totalSeconds % (24 * 3600)) ~/ 3600;
                                  int minutes = (totalSeconds % 3600) ~/ 60;
                                  int seconds = totalSeconds % 60;

                                  List<String> parts = [];

                                  if (days > 0) parts.add("$days d");
                                  if (hours > 0) parts.add("$hours h");
                                  if (minutes > 0) parts.add("$minutes m");
                                  if (seconds > 0 || parts.isEmpty)
                                    parts.add(
                                        "$seconds s"); // Always show seconds if all others are 0

                                  return parts.join(" ");
                                }

                                return Container(
                                  height: 320,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.grey, width: 1.0),
                                    color: Colors.white,
                                  ),
                                  child: Center(
                                    child: Text(
                                      // isListening?'
                                   '',
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue),
                                    ),
                                  ),
                                  //     child:SingleChildScrollView( // Allows scrolling if text overflows
                                  //     //  child:
                                  //      // Center(
                                  //         child: Padding(
                                  //           padding: const EdgeInsets.all(8.0),
                                  //           child: Text(
                                  //             (_webSocketService.secondsElapsed != 0)
                                  //                 ? listeningText
                                  //                 : '',
                                  //             textAlign: TextAlign.left,
                                  //             style: TextStyle(
                                  //               fontSize: 10,
                                  //               //fontWeight: FontWeight.bold,
                                  //               color: Colors.black,
                                  //             ),
                                  //           ),
                                  //         ),
                                  //     //  ),
                                  //     ),
                                );
                              }),
                              const SizedBox(height: 16),
                              const Text(
                                'QR Code for Moile Reporting',
                                style: TextStyle(
                                    fontSize: 10, fontWeight: FontWeight.w500),
                              ),
                              // Container(
                              //   child: QrImageView(
                              //     data: '1233333333',
                              //     version: QrVersions.auto,
                              //     size: 100,
                              //   ),
                            //  ),
                              const SizedBox(height: 16),
                              TextButton(
                                onPressed: () {
                                  // Do something when the link is clicked.
                                },
                                child: const Text(
                                  'https://cutt.lyixygo',
                                  style: TextStyle(
                                      color: Colors.blue,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: Column(
                            // Second Column (Rows)
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 30,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey,
                                          width: 1.0,
                                        ),
                                        color: Colors.grey[200],
                                      ),
                                      child: TextButton(
                                        onPressed: (){
                                        },
                                        child: const Text(
                                          'Start',
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 35,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey,
                                          width: 1.0,
                                        ),
                                        color: Colors.grey[300],
                                      ),
                                      child: TextButton(
                                        onPressed: (){
                                        }
                                            ,
                                        child: const Text(
                                          'Stop',
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 30,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey,
                                          width: 1.0,
                                        ),
                                        color: Colors.grey[300],
                                      ),
                                      child: TextButton(
                                        onPressed: () {},
                                        child: const Text(
                                          'Shutdown',
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
      },
    ).then((_) {
      // _webSocketService
      //     .setStateUpdater((_) {}); // Reset _stateSetter after closing
    });
  }

  bool isListening = false;
  int secondsElapsed = 0;
  Timer? _timer;
  StateSetter? _stateSetter;
  void startListening() {
    setState(() {
      isListening = true;
      secondsElapsed = 0; // Reset counter when starting
    });

    // Start the timer to update every second
    // _timer?.cancel(); // Cancel previous timer if exists
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (isListening) {
        setState(() {
          secondsElapsed += 1; // Increment by 1 second
        });
        // startCheckingZReport();
        if (_stateSetter != null) {
          _stateSetter!(() {}); // Call setState from StatefulBuilder
        }
      }
    });
  }

  void stopListening() {
    setState(() {
      isListening = false;
      secondsElapsed = 0; // Reset counter when stopped
    });

    // Cancel the timer
    _timer?.cancel();
  }

  _showCallerIDServerModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 800,
            width: 900,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'Caller ID',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  height: 50,
                  color: const Color.fromRGBO(33, 55, 70, 1.0),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(
                      child: Text(
                        'Caller ID Server',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(6.0),
                        child: Text('Date:',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 10)),
                      ),
                      Center(
                        child: Container(
                          width: 140,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.grey),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: TextField(
                              // controller: _textEditingController,
                              decoration: InputDecoration(
                                // hintText: 'Enter text',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Container(
                            width: 60,
                            height: 20,
                            color: Colors.grey[300],
                            child: TextButton(
                              onPressed: () {
                                // Add button click logic here
                              },
                              child: const Text('Refresh',
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 10)),
                            ),
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(6.0),
                        child: Text('Command:',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 10)),
                      ),
                      Center(
                        child: Container(
                          width: 70,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.grey),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: TextField(
                              // controller: _textEditingController,
                              decoration: InputDecoration(
                                // hintText: 'Enter text',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Container(
                            width: 100,
                            height: 20,
                            color: Colors.grey[300],
                            child: TextButton(
                              onPressed: () {
                                // Add button click logic here
                              },
                              child: const Text('Apply Command',
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 10)),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.1,
                      ),
                      Center(
                        child: Container(
                          width: 80,
                          height: 20,
                          color: Colors.grey[300],
                          child: TextButton(
                            onPressed: () {
                              // Add button click logic here
                            },
                            child: const Text('Shut Down',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 10)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Column(
                      children: [
                        Text(
                          'Phone Log:',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              fontWeight: FontWeight.w500),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            color: Colors.grey[500],
                            height: MediaQuery.sizeOf(context).height * 0.68,
                            width: MediaQuery.sizeOf(context).width * 0.42,
                            child: DataTable(
                              columnSpacing:
                              40, // Adjust the spacing between columns
                              headingRowHeight:
                              25, // Adjust the height of the table header
                              headingRowColor: MaterialStateColor.resolveWith(
                                      (states) => Colors
                                      .white), // just the height of data rows
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors
                                        .black), // Add a border to the table
                              ),
                              columns: [
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Date',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Date',
                                  // Add custom styling to the table header
                                ),
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Time',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Time',
                                  // Add custom styling to the table header
                                ),
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Phone',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Phone',
                                  // Add custom styling to the table header
                                ),
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Customer',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Customer',
                                  // Add custom styling to the table header
                                ),
                              ],
                              rows: const [
                                // DataRow(cells: [
                                //   DataCell(Text('John')),
                                //   DataCell(Text('25')),
                                //   DataCell(Text('john@example.com')),
                                // ]),
                                // DataRow(cells: [
                                //   DataCell(Text('Sarah')),
                                //   DataCell(Text('30')),
                                //   DataCell(Text('sarah@example.com')),
                                // ]),
                                // DataRow(cells: [
                                //   DataCell(Text('Mike')),
                                //   DataCell(Text('35')),
                                //   DataCell(Text('mike@example.com')),
                                // ]),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          'Phone List:',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              fontWeight: FontWeight.w500),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: MediaQuery.sizeOf(context).height * 0.35,
                            width: MediaQuery.sizeOf(context).width * 0.25,
                            child: DataTable(
                              columnSpacing:
                              40, // Adjust the spacing between columns
                              headingRowHeight:
                              25, // Adjust the height of the table header
                              headingRowColor: MaterialStateColor.resolveWith(
                                      (states) => Colors
                                      .white), // just the height of data rows
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors
                                        .black), // Add a border to the table
                              ),
                              columns: [
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Port',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Port',
                                  // Add custom styling to the table header
                                ),
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Status',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Status',
                                  // Add custom styling to the table header
                                ),
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Start',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Start',
                                  // Add custom styling to the table header
                                ),
                                DataColumn(
                                  label: Container(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(
                                          0.0, 0.0, 4.0, 0.0),
                                      height: 25,
                                      child: Center(
                                          child: const Text(
                                            'Stop',
                                            style: TextStyle(fontSize: 12),
                                          ))),
                                  tooltip: 'Stop',
                                  // Add custom styling to the table header
                                ),
                              ],
                              rows: const [
                                // DataRow(cells: [
                                //   DataCell(Text('John')),
                                //   DataCell(Text('25')),
                                //   DataCell(Text('john@example.com')),
                                // ]),
                                // DataRow(cells: [
                                //   DataCell(Text('Sarah')),
                                //   DataCell(Text('30')),
                                //   DataCell(Text('sarah@example.com')),
                                // ]),
                                // DataRow(cells: [
                                //   DataCell(Text('Mike')),
                                //   DataCell(Text('35')),
                                //   DataCell(Text('mike@example.com')),
                                // ]),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          'Modem Log:',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              fontWeight: FontWeight.w500),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: MediaQuery.sizeOf(context).height * 0.3,
                            width: MediaQuery.sizeOf(context).width * 0.25,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black,
                                width: 1.0,
                              ),
                              color: Colors.white,
                            ),
                            // First Column
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<Map<String, dynamic>> getSqlServerInfo() async {
    final result = await Process.run('powershell', [
      '-Command',
      'Get-WmiObject -Namespace "root\\Microsoft\\SqlServer\\ComputerManagement17" -Class "SqlServerAlias" | Select-Object -Property "AliasName","ServerName","ProtocolName","ConnectionString","UserName","IsWindowsAuthentication","IsSqlServerAuthentication"'
    ]);

    if (result.exitCode == 0) {
      final output = result.stdout.trim();
      final data = output.split('\n').map((line) => line.split(':')).toList();

      final serverName = data[0][1].trim();
      final userName = data[5][1].trim();
      final password = data[6][1].trim();
      final isWindowsAuth = data[7][1].trim().toLowerCase() == 'true';
      final isSqlServerAuth = data[8][1].trim().toLowerCase() == 'true';

      return {
        'serverName': serverName,
        'userName': userName,
        'password': password,
        'isWindowsAuth': isWindowsAuth,
        'isSqlServerAuth': isSqlServerAuth,
      };
    } else {
      throw Exception('Failed to retrieve SQL Server information');
    }
  }
}

String selectedUser = "User 1";

class CloudBridgeDialog extends StatefulWidget {
  @override
  _CloudBridgeDialogState createState() => _CloudBridgeDialogState();
}

final TextEditingController customerNameController = TextEditingController();
final TextEditingController customerIdController = TextEditingController();
TextEditingController companyIdInController = TextEditingController();
final TextEditingController machineIdController =
TextEditingController(text: "");
final TextEditingController passwordController = TextEditingController();
final TextEditingController productController =
TextEditingController(text: "Restaurant Management System");
final TextEditingController customerController = TextEditingController();
final TextEditingController userNameController = TextEditingController();
final TextEditingController userPasswordController = TextEditingController();

class _CloudBridgeDialogState extends State<CloudBridgeDialog> {
  bool autoStart = false;

  // final TextEditingController customerIdController = TextEditingController(text: "CY1CK");
  //  final TextEditingController machineIdController = TextEditingController(text: "{AFT1U-DRG-1GB-PP1-HRWMX}");

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)), // Rounded corners
      child: Container(
        width: MediaQuery.of(context).size.width * 0.6, // 50% of screen width
        height:
        MediaQuery.of(context).size.height * 0.72, // 60% of screen height
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// **Title Container**
            Container(
              width: double.infinity,
              height: 50,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue.shade100, // Light blue background
                // borderRadius: BorderRadius.vertical(top: Radius.circular(12)), // Rounded top corners
                // border: Border(bottom: BorderSide(color: Colors.grey.shade300)), // Bottom border
              ),
              child: Center(
                child: Text(
                  'Cloud Server Bridge Settings',
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black),
                ),
              ),
            ),

            /// **Dialog Content**
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: buildTextField(
                                "Customer ID:", customerIdController)),
                        SizedBox(width: 10),
                        Expanded(
                            child: buildTextField(
                                "Machine ID:", machineIdController)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                            child: buildTextField(
                                "Password:", passwordController)),
                        SizedBox(width: 10),
                        Expanded(
                            child:
                            buildTextField("Product:", productController)),
                      ],
                    ),
                    SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Checkbox(
                                    value: autoStart,
                                    onChanged: (value) =>
                                        setState(() => autoStart = value!),
                                  ),
                                  Text("Auto Start"),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                            child: buildTextField(
                                "Customer:", customerController)),
                      ],
                    ),
                    SizedBox(height: 14),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Mobile Users",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(height: 5),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.3,
                                padding: EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      // height:90,
                                      padding: EdgeInsets.all(
                                          8.0), // Optional: Adds padding inside the container
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors
                                                .grey), // Optional: Adds a border
                                        borderRadius: BorderRadius.circular(
                                            8.0), // Optional: Adds rounded corners
                                      ),
                                      child: DropdownButtonFormField<String>(
                                        value: selectedUser,
                                        onChanged: (newValue) {
                                          setState(
                                                  () => selectedUser = newValue!);
                                          var selectedUserData =
                                          companyData!["users"].firstWhere(
                                                  (user) =>
                                              user["usercode"] ==
                                                  selectedUser,
                                              orElse: () => null);

                                          // Set username in the TextEditingController
                                          userNameController.text =
                                              selectedUserData?["username"] ??
                                                  "";
                                          userPasswordController.text = '';
                                        },
                                        items: [
                                          "Select User",
                                          "User 1",
                                          "User 2"
                                        ]
                                            .map((user) => DropdownMenuItem(
                                            value: user, child: Text(user)))
                                            .toList(),
                                        decoration: InputDecoration(
                                          labelText: "User",
                                          border: InputBorder.none,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    buildTextField(
                                        "User Name:", userNameController),
                                    SizedBox(height: 10),
                                    buildPasswordField(
                                        "Password:", userPasswordController),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        (companyData == null || companyData!.isEmpty)
                            ? Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              // Add your button action here
                              _showAddCustomerModal(context);
                            },
                            style: ElevatedButton.styleFrom(
                              primary: Colors.grey
                                  .shade500, // Set the button color (replace with your desired color)
                            ),
                            child: Text("Registraion"), // Button label
                          ),
                        )
                            : Container(),
                      ],
                    ),
                    // SizedBox(height: 14),

                    // buildTextField("Customer:", customerController),
                    // SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            /// **Dialog Buttons**
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Close',
                      style: TextStyle(color: Colors.grey.shade500),
                    )),
                SizedBox(width: 10),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      primary: Colors.grey
                          .shade500, // Set the button color (replace with your desired color)
                    ),
                    onPressed: () async {
                      Map<String, dynamic> userData = {
                        'username': userNameController.text,
                        'password': userPasswordController
                            .text, // Add other fields as needed
                        'company': customerIdController.text,
                        //'company': 'XZXXO',
                        // 'usercode': selectedUser
                        'usercode': generateUserCode(),
                        // Add more fields as required by your API
                      };

                      // Create an instance of ApiService


                      try {
                        // Call createData function from ApiService

                        // Handle the response here

                        // You can perform other actions based on the response
                      } catch (e) {
                        // Handle errors here
                      }
                      Navigator.of(context).pop();
                    },
                    child: Text('Save')),
              ],
            ),
          ],
        ),
      ),
    );
  }
  String generateUserCode() {
    final now = DateTime.now();
    final timestamp = '${now.year}${_pad(now.month)}${_pad(now.day)}${_pad(now.hour)}${_pad(now.minute)}${_pad(now.second)}';
    final random = Random().nextInt(1000).toString().padLeft(3, '0'); // Random 3-digit number

    return 'USR$timestamp$random'; // Example: USR20250510121030987
  }

  String _pad(int value) {
    return value.toString().padLeft(2, '0');
  }
  final GlobalKey<FormState> _customerKey = GlobalKey<FormState>();
  _showAddCustomerModal(context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: (Platform.isWindows)
                ? 150
                : MediaQuery.sizeOf(context).height * 0.25,
            width: 380,
            color: Colors.grey[200],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  toolbarHeight: 25,
                  elevation: 0,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  title: Row(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          'Elixir POS',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Spacer(),
                      Container(
                          width: 20,
                          //padding: const EdgeInsets.only(right:2.0),
                          child: IconButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            icon: Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                          )),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Enter Customer',
                        style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      // const SizedBox(height: 4.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows)
                                ? 22
                                : MediaQuery.sizeOf(context).height * 0.04,
                            width: 63,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              border: Border.all(
                                color: Colors.blue,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                // TODO: Implement button logic

                                // Navigator.of(context).pop();
                                Map<String, dynamic> customerData = {
                                  'name': customerNameController
                                      .text, // Add other fields as needed
                                  'machinecode': machineIdController.text,
                                  //  'machinecode':'a3ec03cfc35b1396-16D9183C-782F-4C9D-B0E0-0FDA58B436C2',

                                  // Add more fields as required by your API
                                };

                                // Create an instance of ApiService
                                // MyApiService apiService = MyApiService();

                                try {
                                  // Call createData function from ApiService



                                  if (companyData != null) {
                                    setState(() {
                                      customerIdController.text =
                                      companyData!['company_id'];
                                      customerController.text =
                                      companyData!['company_name'];
                                      // if(selectedUser=="User 1"){
                                      var selectedUserData =
                                      companyData!["users"].firstWhere(
                                              (user) =>
                                          user["usercode"] ==
                                              selectedUser,
                                          orElse: () => null);

                                      // Set username in the TextEditingController
                                      userNameController.text =
                                          selectedUserData?["username"] ?? "";
                                      userPasswordController.text = '';
                                      // }
                                    });
                                  }

                                  // You can perform other actions based on the response
                                } catch (e) {
                                  // Handle errors here
                                }
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'OK',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows)
                                ? 22
                                : MediaQuery.sizeOf(context).height * 0.04,
                            width: 63,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              border: Border.all(
                                color: Colors.black38,
                                width: 1.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {
                                // TODO: Implement button logic
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Center(
                        child: Container(
                          height: 25,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                              width: 1.0,
                            ),
                          ),
                          child: Form(
                            key: _customerKey,
                            child: Padding(
                                padding: EdgeInsets.only(
                                    bottom: (Platform.isWindows) ? 8.0 : 2.0,
                                    left: 5),
                                child: TextFormField(
                                  autofocus: true,
                                  controller: customerNameController,
                                  style: TextStyle(
                                    fontSize: 12, // Customize the font size
                                    color: Colors
                                        .black, // Customize the text color
                                    fontWeight: FontWeight
                                        .w500, // Customize the font weight
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                  ),
                                )),
                          ),
                        ),
                      ),

                      //const SizedBox(height: 15.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// **Reusable Text Field Widget**
  Widget buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12)),
        SizedBox(height: 5),
        Container(
          height: 30,
          child: TextField(
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              contentPadding:
              EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            ),
          ),
        ),
      ],
    );
  }

  /// **Reusable Password Field Widget**
  Widget buildPasswordField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 5),
        Container(
          height: 30,
          child: TextField(
            controller: controller,
            obscureText: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              //isDense: true, // Reduce height
              contentPadding:
              EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            ),
          ),
        ),
      ],
    );
  }
}

Map<String, dynamic>? companyData = {};
Future<String> getMachineCode() async {
  // Format the dates to show only the date part

  // Create the XML document
  var builder = xml.XmlBuilder();

  // Build your XML here (Example: builder.element('LicenseInfo', ...)

  // Convert XML document to String
  var xmlString = builder.buildDocument().toXmlString(pretty: true);

  String filePath = '';

  if (Platform.isWindows) {
    filePath = 'license_info.lic'; // Adjust path for Windows
  } else {
    // Directory? downloadsDirectory = await getExternalStorageDirectory();
    // filePath = downloadsDirectory!.path + '/license_info.lic';
  }

  if (await File(filePath).exists()) {
    // Read the content of the file
    final xmlString = await File(filePath).readAsString();

    // Parse the XML content
    final document = xml.XmlDocument.parse(xmlString);

    final licenseInfoElement = document.findElements('LicenseInfo').first;

    // Retrieve nested elements
    final licenseType =
        licenseInfoElement.findElements('LicenseType').first.text;
    // final machineCodeElement = licenseInfoElement.findAllElements('MachineCode').first;

    //
    // // Update its text content
    // machineCodeElement.innerText = 'a3ec03cfc35b1396-16D9183C-782F-4C9D-B0E0-0FDA58B436C2';
    final machineCode =
        licenseInfoElement.findElements('MachineCode').first.text;

    machineIdController.text = machineCode;

    return machineCode;
  } else {
    // Handle the case where the file does not exist
    throw FileSystemException('The file does not exist at path: $filePath');
  }
}

/// **Function to Show the Dialog**
void showCloudBridgeDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => CloudBridgeDialog(),
  );
}
