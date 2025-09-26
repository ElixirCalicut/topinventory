// import 'dart:io';
// import 'dart:typed_data';
// import 'package:blue_thermal_printer/blue_thermal_printer.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_pos_printer_platform/esc_pos_utils_platform/esc_pos_utils_platform.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:syncfusion_flutter_pdf/pdf.dart';
// import 'package:intl/intl.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';
//
// class ReportsScreen extends StatefulWidget {
//   const ReportsScreen({Key? key}) : super(key: key);
//
//   @override
//   State<ReportsScreen> createState() => _ReportsScreenState();
// }
//
// class _ReportsScreenState extends State<ReportsScreen> {
//   String selectedOption = '';
//   var saleDate;
//   var sDate;
//   double total = 0;
//   int dineInTotal = 0;
//   double dineInTotalRate = 0;
//   int takeAwayTotal = 0;
//   double takeAwayTotalRate = 0;
//   int onlineTotal = 0;
//   double onlineTotalRate = 0;
//   int deliveryTotal = 0;
//   double deliveryTotalRate = 0;
//   String ratePrefix = 'OMR';
//   late int currencyDecimal = 2;
//   List<String> where2Print = [];
//   List<String> printer = [];
//   List<Printer> Printers = [];
//   String slipHeader = '';
//   String slipFooter = '';
//   String slipFooter1 = '';
//   String gstIn = '';
//   String fassaiNo = '';
//   List<String> slipSubHeaders = [];
//   List<String> slipFooters = [];
//   final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
//   int totalnum = 0;
//   String enteredBy = '';
//   @override
//   void initState() {
//     // TODO: implement initState
//
//     super.initState();
//     DateTime today = DateTime.now();
//     fromDate = today;
//     toDate = today;
//     //  handleDetails();
//
//
//     //  getConfigDetails();
//
//     // ListAllOrders(context);
//   }
//
//   String formattedDate = '';
//   getDetails() async {
//     enteredBy = await _secureStorage.read(key: 'username') ?? '';
//     DateTime currentDate = DateTime.now();
//
//     // Format the date and time as a string in the 'yyyy-MM-dd HH:mm:ss' format
//     formattedDate = DateFormat('yyyy-MM-dd HH:mm').format(currentDate);
//   }
//
//   String _deviceType = '';
//   bool standAlone = false;
//
//
//   List<dynamic> providerList = [];
//   List<dynamic> providerIDList = [];
//   String selectedprovider = '';
//   late double selectedProviderID;
//   String selectedKOTPrinter = '';
//   String selectedInvoicePrinter = '';
//   bool allowInvoicePrinter = true;
//   bool allowKOTPrinter = true;
//   var dayOpenDetails;
//   var settingsDetails;
//   String outlet = '';
//   DateTime? fromDate;
//   DateTime? toDate;
//   final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.grey,
//         title: const Text("Sales Report"),
//         actions: <Widget>[
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Row(
//               children: [
//                 // Container for the "From" date
//                 Container(
//                   width: 180,
//                   height: 40, // Set a width to ensure proper layout
//                   padding: EdgeInsets.symmetric(horizontal: 8.0),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     border: Border.all(color: Colors.black),
//                     borderRadius: BorderRadius.circular(4.0),
//                   ),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: TextField(
//                           controller: TextEditingController(
//                             text: fromDate != null
//                                 ? dateFormat.format(fromDate!)
//                                 : 'Select From Date',
//                           ),
//                           readOnly: true,
//                           decoration: InputDecoration(
//                             border: InputBorder.none,
//                             contentPadding: EdgeInsets.all(8.0),
//                           ),
//                           onTap: () => _selectDate1(context, isFromDate: true),
//                         ),
//                       ),
//                       IconButton(
//                         icon: Icon(Icons.calendar_today, color: Colors.black),
//                         onPressed: () =>
//                             _selectDate1(context, isFromDate: true),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(width: 16),
//                 // Container for the "To" date
//                 Container(
//                   width: 180,
//                   height: 40, // Set a width to ensure proper layout
//                   padding: EdgeInsets.symmetric(horizontal: 8.0),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     border: Border.all(color: Colors.black),
//                     borderRadius: BorderRadius.circular(4.0),
//                   ),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: TextField(
//                           controller: TextEditingController(
//                             text: toDate != null
//                                 ? dateFormat.format(toDate!)
//                                 : 'Select To Date',
//                           ),
//                           readOnly: true,
//                           decoration: InputDecoration(
//                             border: InputBorder.none,
//                             contentPadding: EdgeInsets.all(8.0),
//                           ),
//                           onTap: () => _selectDate1(context, isFromDate: false),
//                         ),
//                       ),
//                       IconButton(
//                         icon: Icon(
//                           Icons.calendar_today,
//                           color: Colors.black,
//                         ),
//                         onPressed: () =>
//                             _selectDate1(context, isFromDate: false),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Row(
//             children: [
//               _buildButton('Daily Invoices'),
//               _buildButton('Daily Summary'),
//               _buildButton('X Report'),
//               _buildButton('Z Report'),
//             ],
//           ),
//           Row(
//             children: [
//               _buildButton('Credit Collections'),
//               _buildButton('Credit Sales'),
//               _buildButton('Hourly Sales'),
//               _buildButton('Itemwise Sales'),
//             ],
//           ),
//           Row(
//             children: [
//               _buildButton('Sales by Sale Type'),
//               _buildButton('Groupwise Sales'),
//               _buildButton('Waiter wise'),
//               _buildButton('Deliveryboy wise'),
//             ],
//           ),
//           Row(
//             children: [
//               _buildButton('Customer Ledger'),
//               _buildButton('Customer Pending Payments'),
//               _buildButton('Discount Report'),
//               _buildButton('Customer List'),
//             ],
//           ),
//           Row(
//             children: [
//               _buildButton('Groupwise Itemwise Sales'),
//               _buildButton('User wise'),
//               _buildButton('Void Report'),
//               _buildButton('Stock Report'),
//             ],
//           ),
//           Row(
//             children: [
//               _buildButton('Cost of Sales Reports'),
//               _buildButton('Online Sales'),
//             ],
//           ),
//           const Padding(
//             padding: EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Text(
//                   "VAT Reports",
//                   style: TextStyle(
//                       color: Colors.grey,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold),
//                 )
//               ],
//             ),
//           ),
//           Row(
//             children: [
//               _buildButton('VAT Report'),
//               // _buildButton('Monthly Report'),
//             ],
//           )
//         ],
//       ),
//     );
//   }
//
//   Future<void> _selectDate1(BuildContext context,
//       {required bool isFromDate}) async {
//     final DateTime? selectedDate = await showDatePicker(
//       context: context,
//       initialDate: isFromDate
//           ? (fromDate ?? DateTime.now())
//           : (toDate ?? DateTime.now()),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//
//     if (selectedDate != null &&
//         selectedDate != (isFromDate ? fromDate : toDate)) {
//       setState(() {
//         if (isFromDate) {
//           fromDate = selectedDate;
//         } else {
//           toDate = selectedDate;
//         }
//       });
//     }
//   }
//
//   Widget _buildButton(String value) {
//     return Padding(
//       padding: const EdgeInsets.all(4.0),
//       child: Container(
//         decoration: BoxDecoration(
//           color: const Color(0xFF1E3D5C),
//           border: Border.all(
//             color: Colors.white,
//             width: 1.0,
//           ),
//         ),
//         width: 200.0,
//         height: 60.0,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.note,
//               color: Colors.grey[300],
//             ),
//             MaterialButton(
//               onPressed: () async {
//                 // if (value == 'Daily Invoices') {
//                 //   // generateDailyInvoicesPDF(context);
//                 //   if (Platform.isAndroid) {
//                 //     generateInvoiceReport(context, fromDate!, toDate!);
//                 //   } else {
//                 //     generateInvoiceReportInWindows(context, fromDate!, toDate!);
//                 //   }
//                 // }
//                 // else if (value == 'Daily Summary') {
//                 //   // generateDailyInvoiceSummaryPDF(context,fromDate!,toDate!);
//                 //   if (Platform.isAndroid) {
//                 //     generateInvoiceSummaryReport(context, fromDate!, toDate!);
//                 //     // generateDailyInvoiceSummaryPDF(context,fromDate!,toDate!);
//                 //   } else {
//                 //     generateInvoiceSummaryReportInWindows(
//                 //         context, fromDate!, toDate!);
//                 //   }
//                 // }
//                 // else if (value == 'Online Sales') {
//                 //   _showOnlineSalesModal(context);
//                 // }
//                 // // else if(value=='Monthly Report'){
//                 // //   generateMonthlyReport(context);
//                 // // }
//                 //
//                 // else if (value == 'X Report') {
//                 //   // XReport(context);
//                 //   XClosingReport(context);
//                 //   _selectPrinterZReport(context);
//                 // } else if (value == 'Z Report') {
//                 //   ZReport(context);
//                 // } else if (value == 'Credit Collections') {
//                 //   //  onPressed: () {
//                 //   // Add code for button 1
//                 //   Navigator.push(
//                 //     context,
//                 //     MaterialPageRoute(
//                 //         builder: (context) =>
//                 //         const CreditScreen(action: 'Credit Receipts')),
//                 //   );
//                 //   // }
//                 // } else if (value == 'Credit Sales') {
//                 //   Navigator.push(
//                 //     context,
//                 //     MaterialPageRoute(
//                 //         builder: (context) =>
//                 //         const CreditScreen(action: 'Credit Sales')),
//                 //   );
//                 // } else if (value == 'Hourly Sales') {
//                 //   generateHourlySalesPDF(context);
//                 // } else if (value == 'Itemwise Sales') {
//                 //   generateItemwiseSalesPDF(context, fromDate!, toDate!);
//                 // } else if (value == 'Sales by Sale Type') {
//                 // } else if (value == 'Groupwise Sales') {
//                 //   generateGroupwiseSalesPDF(context);
//                 // } else if (value == 'Waiter wise') {
//                 //   // generatewaiterwisePDF(context);
//                 //   //  Navigator.push(
//                 //   //      context,
//                 //   //      MaterialPageRoute(
//                 //   //          builder: (context) => CreatePdfStatefulWidget()));
//                 //   PdfHelper pdfHelper = PdfHelper();
//                 //   pdfHelper.generateInvoice(context);
//                 // } else if (value == 'Deliveryboy wise') {
//                 //   generateDeliveryboywisePDF(context);
//                 // } else if (value == 'Customer Ledger') {
//                 //   Navigator.push(
//                 //     context,
//                 //     MaterialPageRoute(
//                 //         builder: (context) => const CustomerScreen()),
//                 //   );
//                 // } else if (value == 'Customer Pending Payments') {
//                 //   generatePendingPaymentsPDF(context);
//                 // } else if (value == 'Discount Report') {
//                 // } else if (value == 'Customer List') {
//                 //   generateCustomerListPDF(context);
//                 // } else if (value == 'Groupwise Itemwise Sales') {
//                 //   generateGroupItemwiseSalesPDF(context);
//                 // } else if (value == 'User wise') {
//                 //   generateUserWiseSalesPDF(context);
//                 // } else if (value == 'Void Report') {
//                 //   generateVoidReportPDF(context);
//                 // } else if (value == 'Stock Report') {
//                 //   _showDialogModal(context);
//                 // } else if (value == 'Cost of Sales Reports') {
//                 // } else if (value == 'VAT Report') {
//                 //   generateVATReportPDF(context);
//                 // }
//               },
//               child: Text(value,
//                   style: TextStyle(fontSize: 12.0, color: Colors.grey[300])),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   _showOnlineSalesModal(context) {
//     showDialog(
//       barrierDismissible: false,
//       context: context,
//       builder: (BuildContext context) {
//         return Dialog(
//           child: Container(
//             height: (Platform.isWindows)
//                 ? 270
//                 : MediaQuery.of(context).size.height * 0.28,
//             width: 220,
//             color: Colors.grey[200],
//             child: Column(
//               children: [
//                 AppBar(
//                   toolbarHeight: 25,
//                   elevation: 0,
//                   backgroundColor: Colors.white,
//                   automaticallyImplyLeading: false,
//                   title: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: const Text(
//                           'Online Sales',
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//                       Spacer(),
//                       Container(
//                         width: 20,
//                         child: IconButton(
//                           onPressed: () {
//                             Navigator.of(context).pop();
//                           },
//                           icon: Icon(
//                             Icons.close,
//                             size: 16,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20),
//                       _buildTextFieldRow(
//                         label: 'From        ',
//                         // controller: fromController,
//                       ),
//                       SizedBox(height: 10),
//                       _buildTextFieldRow(
//                         label: 'To             ',
//                         // controller: toController,
//                       ),
//                       SizedBox(height: 10),
//                       Row(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.all(6.0),
//                             child: Text(
//                               'Provider',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w500,
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 10),
//                           Container(
//                             height: 20,
//                             decoration: BoxDecoration(
//                               color: Colors.grey[300],
//                             ),
//                             child: StatefulBuilder(builder:
//                                 (BuildContext builderContext,
//                                 StateSetter setState) {
//                               return Center(
//                                 child: DropdownButtonHideUnderline(
//                                   child: DropdownButton2<String>(
//                                     isExpanded: true,
//                                     hint: Text(
//                                       'Select Provider',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Theme.of(context).hintColor,
//                                       ),
//                                     ),
//                                     items: providerList
//                                         .map((item) => DropdownMenuItem<String>(
//                                       value: item,
//                                       child: Text(
//                                         item,
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                         ),
//                                       ),
//                                     ))
//                                         .toList(),
//                                     value: selectedprovider,
//                                     onChanged: (String? value) {
//                                       setState(() {
//                                         selectedprovider = value ?? "";
//                                       });
//                                     },
//                                     buttonStyleData: const ButtonStyleData(
//                                       padding:
//                                       EdgeInsets.symmetric(horizontal: 16),
//                                       height: 40,
//                                       width: 183,
//                                     ),
//                                     menuItemStyleData: const MenuItemStyleData(
//                                       height: 40,
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             }),
//                           ),
//                           // Container(
//                           //   width: MediaQuery.sizeOf(
//                           //       context)
//                           //       .width *
//                           //       0.09, // Adjusted width
//                           //   height: MediaQuery.sizeOf(
//                           //       context)
//                           //       .height *
//                           //       0.02,
//                           //   padding: const EdgeInsets
//                           //       .symmetric(
//                           //       horizontal: 12.0),
//                           //   decoration: BoxDecoration(
//                           //     border: Border.all(
//                           //         color: Colors.grey.shade500),
//                           //   ),
//                           //   child:
//                           //   DropdownButton<String>(
//                           //     value: selectedprovider,
//                           //     underline: Container(),
//                           //     onChanged: (newValue) {
//                           //       setState(() {
//                           //         selectedprovider =
//                           //         newValue!;
//                           //       });
//                           //     },
//                           //     items: providerList.map<
//                           //         DropdownMenuItem<
//                           //             String>>(
//                           //           (value) {
//                           //         return DropdownMenuItem<
//                           //             String>(
//                           //           value: value,
//                           //           child: Text(value),
//                           //         );
//                           //       },
//                           //     ).toList(),
//                           //   ),
//                           // ),
//                         ],
//                       ),
//                       SizedBox(height: 20),
//                       // Add button
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Container(
//                             height: (Platform.isWindows) ? 30 : 40,
//                             width: 90,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: Colors.grey.shade400,
//                                 width: 1.0,
//                               ),
//                               color: Colors.grey[300],
//                             ),
//                             child: TextButton(
//                                 onPressed: () async {
//
//                                 },
//                                 child: Row(children: [
//                                   //  Padding(
//                                   //  padding: const EdgeInsets.all(1.0),
//                                   //   child: Image.asset(
//                                   //     'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
//                                   //     // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
//                                   //     // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
//                                   //   ),
//                                   // ),
//                                   // Spacer(),
//                                   Center(
//                                     child: Text(
//                                       'Show Report',
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                   ),
//                                 ])),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildTextFieldRow({
//     required String label,
//     TextEditingController? controller,
//   }) {
//     return Row(
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(6.0),
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//         Container(
//           height: 24,
//           width: 180,
//           decoration: BoxDecoration(
//             border: Border.all(
//               color: Colors.grey.shade500,
//               width: 1,
//             ),
//             color: Colors.white,
//           ),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 2, bottom: 6),
//                   child: TextField(
//                     autofocus: true,
//                     controller: controller,
//                     // textAlign: TextAlign.center, // Center aligns the text
//                     style: TextStyle(
//                       fontSize: 12, // Adjust the font size as needed
//                     ),
//                     decoration: const InputDecoration(
//                       border: InputBorder.none,
//                     ),
//                     readOnly: true,
//                   ),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () => _selectDate(context, controller!),
//                 child: Padding(
//                   padding: const EdgeInsets.only(bottom: 12.0),
//                   child: Icon(
//                     Icons.calendar_month_outlined,
//                     color: Colors.grey.shade700,
//                     size: 20,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   _showDialogModal(context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return Dialog(
//           child: Container(
//             height: MediaQuery.sizeOf(context).height * 0.5,
//             width: MediaQuery.sizeOf(context).width * 0.3,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 AppBar(
//                   //color:const Color.fromRGBO(33, 55, 70, 1.0),// Set the background color here
//                   toolbarHeight: 25,
//                   backgroundColor: Colors.white,
//                   title: const Text(
//                     'Stock Report',
//                     style: TextStyle(
//                         color: Colors.black,
//                         fontWeight: FontWeight.w500,
//                         fontSize: 10),
//                   ),
//                   actions: [
//                     IconButton(
//                       icon: const Icon(
//                         Icons.close,
//                         size: 14,
//                         color: Colors.black,
//                       ),
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                     ),
//                   ],
//                 ),
//                 Container(
//                   height: MediaQuery.sizeOf(context).height * 0.5,
//                   width: MediaQuery.sizeOf(context).width,
//                   color: Colors.grey[300],
//                   child: Column(
//                     children: [
//                       Container(
//                         height: 50,
//                         width: MediaQuery.sizeOf(context).width,
//                         color: const Color.fromRGBO(
//                             33, 55, 70, 1.0), // Set the background color here
//                         child: const Center(
//                             child: Text(
//                               'Raw Material Stock Report',
//                               style: TextStyle(
//                                   color: Colors.white, fontWeight: FontWeight.w600),
//                             )),
//                       ),
//                       const SizedBox(height: 20),
//                       const Text('Date Period',
//                           style: TextStyle(fontSize: 10.0)),
//                       const SizedBox(height: 10),
//                       Container(
//                         margin: const EdgeInsets.all(20),
//                         padding: const EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                         ),
//                         child: Row(
//                           children: [
//                             Text('Text 1:'),
//                             SizedBox(width: 10),
//                             Expanded(
//                               child: Container(child: TextField()),
//                             ),
//                             SizedBox(height: 10),
//                             Text('Text 2:'),
//                             SizedBox(width: 10),
//                             Expanded(
//                               child: TextField(),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Future<void> saveAndLaunchFile(List<int> bytes, String fileName) async {
//     try {
//       final path = (await getTemporaryDirectory()).path;
//
//       final file = File('$path/$fileName');
//       await file.writeAsBytes(bytes);
//
//       // final filePath = 'C:\\Users\\Hp\\AppData\\Local\\Temp\\Invoice.pdf';
//       // final normalizedFilePath = filePath.replaceAll('/', '\\');
//
//
//     } catch (e) {}
//     // Launch the PDF file
//     // (You can use the file.path to launch it with the appropriate platform-specific method)
//   }
//
//   late DateTime _selectedDate;
//
//   Future<void> _selectDate(
//       BuildContext context, TextEditingController controller) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//
//     //if (picked != null && picked != _selectedDate) {
//     setState(() {
//       _selectedDate = picked!;
//
//       controller.text =
//           "${picked.day}/${picked.month}/${picked.year}".toString();
//     });
//     //}
//   }
//
//   // Future<void> generateInvoice() async {
//   //   //Create a PDF document.
//   //   final PdfDocument document = PdfDocument();
//   //   //Add page to the PDF
//   //   final PdfPage page = document.pages.add();
//   //
//   //   //Get page client size
//   //   final Size pageSize = page.getClientSize();
//   //   //Draw rectangle
//   //   page.graphics.drawRectangle(
//   //       bounds: Rect.fromLTWH(0, 0, pageSize.width, pageSize.height),
//   //       pen: PdfPen(PdfColor(142, 170, 219)));
//   //   //Generate PDF grid.
//   //   final PdfGrid grid = getGrid();
//   //   //Draw the header section by creating text element
//   //   final PdfLayoutResult result = drawHeader(page, pageSize, grid);
//   //   //Draw grid
//   //   drawGrid(page, grid, result);
//   //   //Add invoice footer
//   //   drawFooter(page, pageSize);
//   //   //Save the PDF document
//   //   final List<int> bytes = document.saveSync();
//   //   //File('Invoice.pdf').writeAsBytes(await document.save());
//   //   //Dispose the document.
//   //   document.dispose();
//   //
//   //   //Save and launch the file.
//   //   await saveAndLaunchFile(bytes, 'Invoice.pdf');
//   // }
//   //
//   // //Draws the invoice header
//   // PdfLayoutResult drawHeader(PdfPage page, Size pageSize, PdfGrid grid) {
//   //   //Draw rectangle
//   //   page.graphics.drawRectangle(
//   //       brush: PdfSolidBrush(PdfColor(91, 126, 215)),
//   //       bounds: Rect.fromLTWH(0, 0, pageSize.width - 115, 90));
//   //   //Draw string
//   //   page.graphics.drawString(
//   //       'INVOICE', PdfStandardFont(PdfFontFamily.helvetica, 30),
//   //       brush: PdfBrushes.white,
//   //       bounds: Rect.fromLTWH(25, 0, pageSize.width - 115, 90),
//   //       format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle));
//   //
//   //   page.graphics.drawRectangle(
//   //       bounds: Rect.fromLTWH(400, 0, pageSize.width - 400, 90),
//   //       brush: PdfSolidBrush(PdfColor(65, 104, 205)));
//   //
//   //   page.graphics.drawString(r'$' + getTotalAmount(grid).toString(),
//   //       PdfStandardFont(PdfFontFamily.helvetica, 18),
//   //       bounds: Rect.fromLTWH(400, 0, pageSize.width - 400, 100),
//   //       brush: PdfBrushes.white,
//   //       format: PdfStringFormat(
//   //           alignment: PdfTextAlignment.center,
//   //           lineAlignment: PdfVerticalAlignment.middle));
//   //
//   //   final PdfFont contentFont = PdfStandardFont(PdfFontFamily.helvetica, 9);
//   //   //Draw string
//   //   page.graphics.drawString('Amount', contentFont,
//   //       brush: PdfBrushes.white,
//   //       bounds: Rect.fromLTWH(400, 0, pageSize.width - 400, 33),
//   //       format: PdfStringFormat(
//   //           alignment: PdfTextAlignment.center,
//   //           lineAlignment: PdfVerticalAlignment.bottom));
//   //   //Create data foramt and convert it to text.
//   //   final DateFormat format = DateFormat.yMMMMd('en_US');
//   //   final String invoiceNumber =
//   //       'Invoice Number: 2058557939\r\n\r\nDate: ${format.format(DateTime.now())}';
//   //   final Size contentSize = contentFont.measureString(invoiceNumber);
//   //   // ignore: leading_newlines_in_multiline_strings
//   //   const String address = '''Bill To: \r\n\r\nAbraham Swearegin,
//   //       \r\n\r\nUnited States, California, San Mateo,
//   //       \r\n\r\n9920 BridgePointe Parkway, \r\n\r\n9365550136''';
//   //
//   //   PdfTextElement(text: invoiceNumber, font: contentFont).draw(
//   //       page: page,
//   //       bounds: Rect.fromLTWH(pageSize.width - (contentSize.width + 30), 120,
//   //           contentSize.width + 30, pageSize.height - 120));
//   //
//   //   return PdfTextElement(text: address, font: contentFont).draw(
//   //       page: page,
//   //       bounds: Rect.fromLTWH(30, 120,
//   //           pageSize.width - (contentSize.width + 30), pageSize.height - 120))!;
//   // }
//   //
//   // //Draws the grid
//   // void drawGrid(PdfPage page, PdfGrid grid, PdfLayoutResult result) {
//   //   Rect? totalPriceCellBounds;
//   //   Rect? quantityCellBounds;
//   //   //Invoke the beginCellLayout event.
//   //   grid.beginCellLayout = (Object sender, PdfGridBeginCellLayoutArgs args) {
//   //     final PdfGrid grid = sender as PdfGrid;
//   //     if (args.cellIndex == grid.columns.count - 1) {
//   //       totalPriceCellBounds = args.bounds;
//   //     } else if (args.cellIndex == grid.columns.count - 2) {
//   //       quantityCellBounds = args.bounds;
//   //     }
//   //   };
//   //   //Draw the PDF grid and get the result.
//   //   result = grid.draw(
//   //       page: page, bounds: Rect.fromLTWH(0, result.bounds.bottom + 40, 0, 0))!;
//   //
//   //   //Draw grand total.
//   //   page.graphics.drawString('Grand Total',
//   //       PdfStandardFont(PdfFontFamily.helvetica, 9, style: PdfFontStyle.bold),
//   //       bounds: Rect.fromLTWH(
//   //           quantityCellBounds!.left,
//   //           result.bounds.bottom + 10,
//   //           quantityCellBounds!.width,
//   //           quantityCellBounds!.height));
//   //   page.graphics.drawString(getTotalAmount(grid).toString(),
//   //       PdfStandardFont(PdfFontFamily.helvetica, 9, style: PdfFontStyle.bold),
//   //       bounds: Rect.fromLTWH(
//   //           totalPriceCellBounds!.left,
//   //           result.bounds.bottom + 10,
//   //           totalPriceCellBounds!.width,
//   //           totalPriceCellBounds!.height));
//   // }
//   //
//   // //Draw the invoice footer data.
//   // void drawFooter(PdfPage page, Size pageSize) {
//   //   final PdfPen linePen =
//   //       PdfPen(PdfColor(142, 170, 219), dashStyle: PdfDashStyle.custom);
//   //   linePen.dashPattern = <double>[3, 3];
//   //   //Draw line
//   //   page.graphics.drawLine(linePen, Offset(0, pageSize.height - 100),
//   //       Offset(pageSize.width, pageSize.height - 100));
//   //
//   //   const String footerContent =
//   //       // ignore: leading_newlines_in_multiline_strings
//   //       '''800 Interchange Blvd.\r\n\r\nSuite 2501, Austin,
//   //        TX 78721\r\n\r\nAny Questions? support@adventure-works.com''';
//   //
//   //   //Added 30 as a margin for the layout
//   //   page.graphics.drawString(
//   //       footerContent, PdfStandardFont(PdfFontFamily.helvetica, 9),
//   //       format: PdfStringFormat(alignment: PdfTextAlignment.right),
//   //       bounds: Rect.fromLTWH(pageSize.width - 30, pageSize.height - 70, 0, 0));
//   // }
//
//   //Create PDF grid and return
//   // PdfGrid getGrid() {
//   //   //Create a PDF grid
//   //   final PdfGrid grid = PdfGrid();
//   //   //Secify the columns count to the grid.
//   //   grid.columns.add(count: 5);
//   //   //Create the header row of the grid.
//   //   final PdfGridRow headerRow = grid.headers.add(1)[0];
//   //   //Set style
//   //   headerRow.style.backgroundBrush = PdfSolidBrush(PdfColor(68, 114, 196));
//   //   headerRow.style.textBrush = PdfBrushes.white;
//   //   headerRow.cells[0].value = 'Product Id';
//   //   headerRow.cells[0].stringFormat.alignment = PdfTextAlignment.center;
//   //   headerRow.cells[1].value = 'Product Name';
//   //   headerRow.cells[2].value = 'Price';
//   //   headerRow.cells[3].value = 'Quantity';
//   //   headerRow.cells[4].value = 'Total';
//   //   //Add rows
//   //   addProducts('CA-1098', 'AWC Logo Cap', 8.99, 2, 17.98, grid);
//   //   addProducts('LJ-0192', 'Long-Sleeve Logo Jersey,M', 49.99, 3, 149.97, grid);
//   //   addProducts('So-B909-M', 'Mountain Bike Socks,M', 9.5, 2, 19, grid);
//   //   addProducts('LJ-0192', 'Long-Sleeve Logo Jersey,M', 49.99, 4, 199.96, grid);
//   //   addProducts('FK-5136', 'ML Fork', 175.49, 6, 1052.94, grid);
//   //   addProducts('HL-U509', 'Sports-100 Helmet,Black', 34.99, 1, 34.99, grid);
//   //   //Apply the table built-in style
//   //   grid.applyBuiltInStyle(PdfGridBuiltInStyle.listTable4Accent5);
//   //   //Set gird columns width
//   //   grid.columns[1].width = 200;
//   //   for (int i = 0; i < headerRow.cells.count; i++) {
//   //     headerRow.cells[i].style.cellPadding =
//   //         PdfPaddings(bottom: 5, left: 5, right: 5, top: 5);
//   //   }
//   //   for (int i = 0; i < grid.rows.count; i++) {
//   //     final PdfGridRow row = grid.rows[i];
//   //     for (int j = 0; j < row.cells.count; j++) {
//   //       final PdfGridCell cell = row.cells[j];
//   //       if (j == 0) {
//   //         cell.stringFormat.alignment = PdfTextAlignment.center;
//   //       }
//   //       cell.style.cellPadding =
//   //           PdfPaddings(bottom: 5, left: 5, right: 5, top: 5);
//   //     }
//   //   }
//   //   return grid;
//   // }
//
//   //Create and row for the grid.
//   void addProducts(String productId, String productName, double price,
//       int quantity, double total, PdfGrid grid) {
//     final PdfGridRow row = grid.rows.add();
//     row.cells[0].value = productId;
//     row.cells[1].value = productName;
//     row.cells[2].value = price.toString();
//     row.cells[3].value = quantity.toString();
//     row.cells[4].value = total.toString();
//   }
//
//   //Get the total amount.
//   double getTotalAmount(PdfGrid grid) {
//     double total = 0;
//     for (int i = 0; i < grid.rows.count; i++) {
//       final String value =
//       grid.rows[i].cells[grid.columns.count - 1].value as String;
//       total += double.parse(value);
//     }
//     return total;
//   }
//
//   // double total = 0;
//   double total1 = 0;
//   double subTotal = 0;
//   double subTotal1 = 0;
//   double discount = 0;
//   double discount1 = 0;
//   // int onlineTotal = 0;
//   // double onlineTotalRate = 0;
//   // int deliveryTotal = 0;
//   // double deliveryTotalRate = 0;
//   int dineInTotal1 = 0;
//   double dineInTotalRate1 = 0;
//   int takeAwayTotal1 = 0;
//   double takeAwayTotalRate1 = 0;
//   int onlineTotal1 = 0;
//   double onlineTotalRate1 = 0;
//   double cashTotal = 0;
//   double visacardtotal = 0;
//   double mastercardtotal = 0;
//   int deliveryTotal1 = 0;
//   double deliveryTotalRate1 = 0;
//   var cashCollection = 0.000;
//   var expenses = 0.000;
//   var cashPurchase = 0.000;
//   List<Map<String, String>> totalRateByProvider = [];
//   Future<void> XClosingReport(BuildContext context) async {
//     final pdf = pw.Document();
//     pdf.addPage(
//       pw.Page(
//         pageFormat: PdfPageFormat.roll57,
//         build: (pw.Context context) {
//           return pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.SizedBox(height: 50),
//               // pw.Container(
//               //   margin: pw.EdgeInsets.only(top: 20),
//               //   child: pw.Image(imageProvider),
//               // ),
//               // pw.SizedBox(height:30),
//               // Heading (Take Away) with black background
//               pw.Center(
//                   child: pw.Text(
//                     slipHeader,
//                     style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 14.0,
//                         fontWeight: pw.FontWeight.bold
//                       // fontWeight: FontWeight.bold,
//                     ),
//                   )),
//
//               // Invoice Number
//
//               pw.Center(
//                   child: pw.Text(
//                     slipSubHeaders.length >= 2
//                         ? slipSubHeaders[0] + ' ' + slipSubHeaders[1]
//                         : '',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 12.0,
//                     ),
//                   )),
//               pw.Center(
//                   child: pw.Text(
//                     slipSubHeaders.length >= 3
//                         ? slipSubHeaders[slipSubHeaders.length - 3]
//                         : '',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 12.0,
//                     ),
//                   )),
//               pw.Center(
//                   child: pw.Text(
//                     slipSubHeaders.length >= 4
//                         ? slipSubHeaders[slipSubHeaders.length - 2]
//                         : '',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//               pw.Center(
//                   child: pw.Text(
//                     slipSubHeaders.length >= 5
//                         ? slipSubHeaders[slipSubHeaders.length - 1]
//                         : '',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//               pw.SizedBox(height: 10.0),
//
//               // Address
//               pw.Center(
//                   child: pw.Text(
//                     slipHeader,
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'X-Report',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'Outlet : $outlet',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'Sale Date :  ' + sDate.toString(),
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'Print Date :  ' + formattedDate.toString(),
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'Cashier: ' + enteredBy!,
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'First Trans :  ' + formattedDate.toString(),
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'Last Trans :  ' + formattedDate.toString(),
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'Total Trans :  ' + totalnum.toString(), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'No. of Guest : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Opening Balance : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     'Sales Value : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Sub Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toString(), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Discount : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               // Table with 2 columns
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Sales Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               // Table with 2 columns
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Credit Sales : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.0', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               // Table with 2 columns
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               // Table with 2 columns
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Taxable Value : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'VAT Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               // Table with 2 columns
//
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Credit Collections : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Cash : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '0', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Card : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '0', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '0', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Payment Value : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Cash', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       totalnum.toStringAsFixed(
//                           currencyDecimal), // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Visa', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '0', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.0', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Master', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '0', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.0', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Credit Collect :', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '0', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.0', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       totalnum.toString(), // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Sales Type : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               // // Date
//
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Dine In : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       dineInTotal.toString(), // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     dineInTotalRate.toString(), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Take Away : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       takeAwayTotal.toString(), // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     takeAwayTotalRate.toStringAsFixed(currencyDecimal),
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Delivery : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       deliveryTotal.toString(), // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     deliveryTotalRate
//                         .toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Online : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       onlineTotal.toString(), // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     onlineTotalRate
//                         .toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       totalnum.toString(), // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Cashout : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Opening Balance : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.0', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Cash Sales : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Cash Collections : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Cashout : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Expense Total : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Cash Purchase : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     '0.00', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0), // Add some spacing
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text(
//                     'Total Cash Out : ', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Container(
//                     width: 200, // Set width for the third column
//                     child: pw.Text(
//                       '', // Placeholder for third column
//                       style: pw.TextStyle(
//                         color: PdfColors.black,
//                         fontSize: 10.0,
//                       ),
//                     ),
//                   ),
//                   pw.SizedBox(width: 10.0), // Adjust spacing between columns
//                   pw.Text(
//                     total.toStringAsFixed(currencyDecimal), // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   ),
//                 ],
//               ),
//               pw.SizedBox(height: 5.0),
//               pw.Center(
//                   child: pw.Text(
//                     '--------------------------------', // Sub Heading
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontSize: 10.0,
//                     ),
//                   )),
//
//               // Date
//
//               pw.SizedBox(height: 5.0),
//               //
//             ],
//           );
//         },
//       ),
//     );
//
//     final pdfPrinter =
//     Printer(name: selectedInvoicePrinter, url: selectedInvoicePrinter);
//
//     await Printing.directPrintPdf(
//       printer: pdfPrinter,
//       // printer: , // Change this to your desired printer type
//       onLayout: (PdfPageFormat format) async => pdf.save(),
//     );
//   }
//
//
//
//   var openingBalance;
//   Future<void> _selectPrinterZReport(BuildContext context) async {
//     // await _print80Invoice(InvoiceNo);
//
//     // await _printReceipt(InvoiceNo);
//     BlueThermalPrinter bluetoothPrinter = BlueThermalPrinter.instance;
//     BluetoothDevice? selectedPrinter;
//     BluetoothDevice? selectedDevice;
//
//     List<BluetoothDevice> devices = await bluetoothPrinter.getBondedDevices();
//
//     if (devices.isEmpty) {
//       return;
//     }
//     //  List<BluetoothDevice> devices = await bluetoothPrinter.getBondedDevices();
//     try {
//       selectedDevice = devices.firstWhere(
//             (device) =>
//         device.name == "BluetoothPrinter" &&
//             device.address == "00:11:22:33:44:55",
//         // orElse: () => null,
//       );
//     } catch (e) {
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: Text('Error'),
//           content: Text('Failed to connect: $e'),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//               child: Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//
//     if (selectedDevice != null) {
//       setState(() {
//         selectedPrinter = selectedDevice;
//       });
//
//       try {
//         await bluetoothPrinter.connect(selectedPrinter!);
//       } catch (e) {
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text('Error'),
//             content: Text('Failed to connect to printer when connect: $e'),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: Text('OK'),
//               ),
//             ],
//           ),
//         );
//       }
//       try {
//         await _printZReport(bluetoothPrinter);
//       } catch (e) {
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text('Error'),
//             content: Text('Failed to connect to create bytes: $e'),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: Text('OK'),
//               ),
//             ],
//           ),
//         );
//       }
//
//       await bluetoothPrinter.disconnect();
//     } else {}
//   }
//
//   Future _printZReport(BlueThermalPrinter bluetoothPrinter) async {
//     final profile = await CapabilityProfile.load();
//     final generator = Generator(PaperSize.mm58, profile);
//     List<int> bytes = [];
//
//     // bytes += generator.text('--- Elixir Coffeshop ---',
//     //     styles: const PosStyles(
//     //       align: PosAlign.center,
//     //       underline: true,
//     //       bold: true,
//     //       height: PosTextSize.size1,
//     //     ));
//
//     // final ByteData data = await rootBundle.load('assets/logo.jpg');
//     // final Uint8List imbytes = data.buffer.asUint8List();
//     // final Image? image = decodeImage(imbytes);
//     // if (image != null) bytes += generator.image(image);
//
//     bytes += generator.text(
//       slipHeader,
//       styles: PosStyles(
//           align: PosAlign.center,
//           height: PosTextSize.size2,
//           width: PosTextSize.size2,
//           bold: true),
//     );
//     for (var i = 0; i < slipSubHeaders.length; i++)
//       bytes += generator.text(slipSubHeaders[i],
//           styles: PosStyles(align: PosAlign.center), linesAfter: 1);
//
//     bytes += generator.hr();
//     bytes += generator.text(
//       'Z Report',
//       styles: PosStyles(
//           align: PosAlign.center,
//           height: PosTextSize.size1,
//           width: PosTextSize.size1,
//           bold: true),
//     );
//     bytes += generator.text('Outlet : $outlet',
//         styles: PosStyles(
//             align: PosAlign.center,
//             height: PosTextSize.size1,
//             width: PosTextSize.size1),
//         linesAfter: 1);
//     bytes += generator.hr();
//     bytes += generator.text(
//       'Sale Date :  ' + sDate.toString(),
//       styles: PosStyles(
//           align: PosAlign.left,
//           height: PosTextSize.size1,
//           width: PosTextSize.size1),
//     );
//     bytes += generator.text(
//       'Print Date :  ' + formattedDate.toString(),
//       styles: PosStyles(
//           align: PosAlign.left,
//           height: PosTextSize.size1,
//           width: PosTextSize.size1),
//     );
//     // bytes += generator.text('User: ' + storedUsername,
//     //   styles: PosStyles(
//     //       align: PosAlign.left,
//     //       height: PosTextSize.size1,
//     //       width: PosTextSize.size1
//     //   ),
//     // );
//     bytes += generator.hr();
//     bytes += generator.text(
//       'First Trans :  ' + formattedDate.toString(),
//       styles: PosStyles(
//           align: PosAlign.left,
//           height: PosTextSize.size1,
//           width: PosTextSize.size1),
//     );
//     bytes += generator.text(
//       'Last Trans :  ' + formattedDate.toString(),
//       styles: PosStyles(
//           align: PosAlign.left,
//           height: PosTextSize.size1,
//           width: PosTextSize.size1),
//     );
//     bytes += generator.text(
//       'Total Trans :  ' + totalnum.toString(),
//       styles: PosStyles(
//           align: PosAlign.left,
//           height: PosTextSize.size1,
//           width: PosTextSize.size1),
//     );
//     bytes += generator.text('No. of guest : ',
//         styles: PosStyles(
//             align: PosAlign.left,
//             height: PosTextSize.size1,
//             width: PosTextSize.size1),
//         linesAfter: 1);
//     bytes += generator.hr();
//
//     bytes += generator.row([
//       PosColumn(text: 'Opening Balance : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: openingBalance.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.text(
//       'Sales Value : ',
//       styles: PosStyles(
//           align: PosAlign.left,
//           height: PosTextSize.size1,
//           width: PosTextSize.size1),
//     );
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Sub Total : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: subTotal.toStringAsFixed(currencyDecimal),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Discount : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: discount.toStringAsFixed(currencyDecimal),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Sales Total : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Credit Sales : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Total : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Taxable Value : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'VAT Total : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Total : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Credit Collections : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(text: '', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Cash : ', width: 7),
//       PosColumn(text: '0', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Card : ', width: 7),
//       PosColumn(text: '0', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Total : ', width: 7),
//       PosColumn(text: '0', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Payment Value : ', width: 7),
//       PosColumn(text: '0', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Cash', width: 7),
//       PosColumn(text: totalnum.toString(), width: 2),
//       PosColumn(
//           text: cashTotal.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Visa : ', width: 7),
//       PosColumn(text: '0', width: 2),
//       PosColumn(
//           text: visacardtotal.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Master : ', width: 7),
//       PosColumn(text: '0', width: 2),
//       PosColumn(
//           text: mastercardtotal.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Credit Collect :', width: 7),
//       PosColumn(text: '0', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Total  :', width: 7),
//       PosColumn(text: totalnum.toString(), width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Sales Type  :', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(text: '', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Dine In : ', width: 7),
//       PosColumn(text: dineInTotal.toString(), width: 2),
//       PosColumn(
//           text: dineInTotalRate.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Take Away  :', width: 7),
//       PosColumn(text: takeAwayTotal.toString(), width: 2),
//       PosColumn(
//           text: takeAwayTotalRate.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Delivery : ', width: 7),
//       PosColumn(text: deliveryTotal.toString(), width: 2),
//       PosColumn(
//           text: deliveryTotalRate.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Online  :', width: 7),
//       PosColumn(text: onlineTotal.toString(), width: 2),
//       PosColumn(
//           text: onlineTotalRate.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Total  :', width: 7),
//       PosColumn(text: totalnum.toString(), width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Cashout : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Opening Balance : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: openingBalance.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Cash Sales : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Cash Collections : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Cashout : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: total.toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Expense Total : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.row([
//       PosColumn(text: 'Cash Purchase : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: '0.00', width: 3, styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     bytes += generator.hr();
//     bytes += generator.row([
//       PosColumn(text: 'Total Cashout : ', width: 7),
//       PosColumn(text: '', width: 2),
//       PosColumn(
//           text: (total +
//               openingBalance +
//               cashCollection -
//               expenses -
//               cashPurchase)
//               .toString(),
//           width: 3,
//           styles: PosStyles(align: PosAlign.right)),
//       // PosColumn(
//       //     text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
//     ]);
//     // bytes += generator.hr();
//     // bytes += generator.row([
//     //   PosColumn(text:'Itemwise Sales : ', width: 7),
//     //   PosColumn(text: '', width: 2),
//     //   PosColumn(
//     //       text: '', width: 3, styles: PosStyles(align: PosAlign.right)),
//     // ]);
//     //
//     // bytes += generator.hr();
//     // for (final item in groupedItemsList)
//     //   bytes += generator.row([
//     //     PosColumn(text: item['ItemName'], width: 7),
//     //     PosColumn(text: item['TotalQty']
//     //         .toInt()
//     //         .toString(), width: 2),
//     //     PosColumn(
//     //         text: item['TotalRate']
//     //             .toString(), width: 3, styles: PosStyles(align: PosAlign.right)),
//     //     // PosColumn(
//     //     //     text: '1.98', width: 2, styles: PosStyles(align: PosAlign.right)),
//     //   ]);
//     // bytes += generator.hr();
//     // bytes += generator.row([
//     //   PosColumn(text:'Departmentwise Sales  : ', width: 7),
//     //   PosColumn(text: '', width: 2),
//     //   PosColumn(
//     //       text: '', width: 3, styles: PosStyles(align: PosAlign.right)),
//     // ]);
//     // bytes += generator.hr();
//     // for (final dep in departmentTotalList)
//     //   bytes += generator.row([
//     //     PosColumn(text: dep['Department'], width: 7),
//     //     PosColumn(text: dep['TotalQty']
//     //         .toInt()
//     //         .toString(), width: 2),
//     //     PosColumn(
//     //         text: dep['TotalRate']
//     //             .toString(), width: 3, styles: PosStyles(align: PosAlign.right)),
//     //     // PosColumn(
//     //     //     text: '1.98', width: 2, styles: PosStyles(align: PosAlign.right)),
//     //   ]);
//     // bytes += generator.hr();
//     // bytes += generator.row([
//     //   PosColumn(text:'Online Provider  : ', width: 7),
//     //   PosColumn(text: '', width: 2),
//     //   PosColumn(
//     //       text: '', width: 3, styles: PosStyles(align: PosAlign.right)),
//     // ]);
//     // bytes += generator.hr();
//     // for (final pro in totalRateByProvider)
//     //   bytes += generator.row([
//     //     PosColumn(text: pro['Provider']!, width: 7),
//     //     PosColumn(text: pro['TotalOrders']!,
//     //         width: 2),
//     //     PosColumn(
//     //         text: pro['TotalRate']
//     //             .toString()
//     //         , width:3, styles: PosStyles(align: PosAlign.right)),
//     //     // PosColumn(
//     //     //     text: '1.98', width: 2, styles: PosStyles(align: PosAlign.right)),
//     //   ]);
//     bytes += generator.hr();
//     // bytes += generator.text( '- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - ',
//     //     styles: PosStyles(align: PosAlign.center));
//
//     // final List<int> barData = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 4];
//     // bytes += generator.barcode(Barcode.upcA(barData), height: 100);
//     bytes += generator.feed(2);
//     bytes += generator.cut();
// //     final printer = Printer(name: 'Two Pilots Demo Printer', url: 'Two Pilots Demo Printer');
// //
// // // Convert your bytes to PDF format
// //     final Uint8List bytes1 = Uint8List.fromList(bytes);
// //
// // // Print the PDF bytes directly to the printer
// //     await Printing.directPrintPdf(
// //       printer: printer,
// //       onLayout: (PdfPageFormat format) async => bytes1,
// //     );
//     try {
//       await bluetoothPrinter.writeBytes(Uint8List.fromList(bytes));
//     } catch (e) {
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: Text('Error'),
//           content: Text('Failed to print write bytes: $e'),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//               child: Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//     return Uint8List.fromList(bytes);
//
//     // _printEscPos(bytes, generator);
//   }
// }
