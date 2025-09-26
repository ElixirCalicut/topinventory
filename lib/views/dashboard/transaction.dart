
import 'package:flutter/material.dart';
import 'package:topinv/views/backoffice/accounts.dart';
import 'package:topinv/views/backoffice/inventorytransactions.dart';
import 'package:topinv/views/backoffice/masterdetails.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({Key? key}) : super(key: key);

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  late List<String> columns = [];
  List<DataColumn> getColumns() {
    return columns
        .map((String column) => DataColumn(label: Text(column)))
        .toList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: const Text("Inventory"),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text("Inventory Master",style: TextStyle(color:Colors.grey,fontSize: 16,fontWeight: FontWeight.bold),)
              ],
            ),
          ),
          Row(
            children: [
              _buildButton('Item Groups'),
              _buildButton('Items'),
              _buildButton('Item Brands'),
              _buildButton('Unit of Measurement'),
            ],
          ),
          Row(
            children: [
              _buildButton('Supplier'),

            ],

          ),

         Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text("Inventory Transactions",style: TextStyle(color:Colors.grey,fontSize: 16,fontWeight: FontWeight.bold),),

                // _buildButton('Local Purchase Order'),
              ],
            ),
          ),
          Row(
            children: [
              _buildButton('Local Purchase Order'),
              _buildButton('Purchase Entry'),
              _buildButton('Purchase Return'),
              _buildButton('Sales Backoffice'),

            ],
          ),
          Row(
            children: [
              _buildButton('Sales Return'),
              _buildButton('Transfer (Out)'),
              _buildButton('Transfer (In)'),

              _buildButton('Delivery Note'),
            ],
          ),
          Row(
            children: [
              _buildButton('Quatation Entry'),

            ],
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text("Inventory Reports",style: TextStyle(color:Colors.grey,fontSize: 16,fontWeight: FontWeight.bold),),

                // _buildButton('Local Purchase Order'),
              ],
            ),
          ),
          Row(
            children: [
              _buildButton('Daily Sales Summary'),
              _buildButton('Daily Details'),
              _buildButton('Profit On Sales'),
              _buildButton('Groupwise Sales'),

            ],
          ),
          Row(
            children: [
              _buildButton('Daily Sales Summary'),
              _buildButton('Daily Purchase Summary'),
              _buildButton('Hourly Sales'),
              _buildButton('Itemwise Report'),

            ],
          ),
          Row(
            children: [
              _buildButton('Stock Report'),
              _buildButton('Sales Return (POS)'),
              _buildButton('Sales Return (Backoffice)'),
              _buildButton('Stock Transfer'),

            ],
          ),
        ],
      ),
    );
  }
  Widget _buildButton(String value) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        decoration: BoxDecoration(
          color:const Color(0xFF1E3D5C),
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
            Icon(Icons.note,color: Colors.grey[300],),
            MaterialButton(
              onPressed: (){
                print("valueeeeeeeeeeeeeeeeeeee$value");
                if(value=='Items'||value=='Item Groups'||value=='Item Brands'||value=='Supplier'||value=='Unit of Measurement'){
                  print("itemsssssssssssssssssssssssss");
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  DetailsScreen(action:value)),
                  );
                }

                else if(value=='Items'||value=='Local Purchase Order'||value=='Purchase Entry'||value=='Purchase Return'||value=='Sales Backoffice'||value=='Sales Return'||value=='Transfer (Out)'||value=='Transfer (In)'||value=='Delivery Note'||value=='Quatation Entry'){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  PurchaseScreen(action:value)),
                  );
                }
                else{
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  SalesReportScreen()),
                  );
                }



              },

              child: Text(value, style:TextStyle(fontSize: 12.0,color: Colors.grey[300])),

            ),
          ],
        ),
      ),
    );
  }
  _showFullModal(context, String value) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false, // should dialog be dismissed when tapped outside
      barrierLabel: "Stock Entry", // label for barrier
      transitionDuration: const Duration(milliseconds: 500), // how long it takes to popup dialog after button click
      pageBuilder: (_, __, ___) { // your widget implementation
        return Scaffold(
          appBar: AppBar(
              backgroundColor:const Color.fromRGBO(33, 55, 70, 1.0),
              centerTitle: true,
              leading: IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white,
                  ),
                  onPressed: (){
                    Navigator.pop(context);
                  }
              ),
              title: const Text(
                "Stock Entry",
                style: TextStyle(color: Colors.white, fontFamily: 'Overpass', fontSize: 20),
              ),
              elevation: 0.0
          ),
          backgroundColor: Colors.white.withOpacity(0.90),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Container(
              height: MediaQuery.sizeOf(context).height,
              width: MediaQuery.sizeOf(context).width,
              color: Colors.grey[200],
              child: Center(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(6.0),
                          child: Text('Date:',style:TextStyle(color:Colors.black,fontWeight: FontWeight.w500,fontSize: 14)),
                        ),
                        Center(
                          child: Container(
                            width: 120,
                            height: 30,

                            decoration: BoxDecoration(
                              color:Colors.white,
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
                              width: 40,
                              height: 30,
                              color: Colors.grey[500],
                              child: TextButton.icon(

                                onPressed: () {
                                  // Add button click logic here
                                },
                                icon:Icon(Icons.refresh,color: Colors.green,size: 16,),
                                label: const Text('',style:TextStyle(color:Colors.black,fontSize: 14)),
                              ),
                            ),
                          ),
                        ),

                        (value=='Daily Stocks Report')?
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: Container(
                              width: 40,
                              height: 30,
                              color: Colors.grey[500],
                              child: TextButton(

                                onPressed: () {
                                  // Add button click logic here
                                },
                                child: const Text('Print',style:TextStyle(color:Colors.black,fontSize: 10)),
                              ),
                            ),
                          ),
                        ):Container(),


                      ],
                    ),

                    (value=='Daily Stocks Entry')?
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(6.0),
                          child: Text('Item:',style:TextStyle(color:Colors.black,fontWeight: FontWeight.w500,fontSize: 14)),
                        ),
                        Center(
                          child: Container(
                            width: 270,
                            height: 20,

                            decoration: BoxDecoration(
                              color:Colors.white,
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
                        const Padding(
                          padding: EdgeInsets.all(6.0),
                          child: Text('Qty:',style:TextStyle(color:Colors.black,fontWeight: FontWeight.w500,fontSize: 14)),
                        ),
                        Center(
                          child: Container(
                            width: 100,
                            height:20,

                            decoration: BoxDecoration(
                              color:Colors.white,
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
                              width: 30,
                              height: 20,
                              color: Colors.grey[500],
                              child: TextButton(

                                onPressed: () {
                                  // Add button click logic here
                                },
                                child: const Text('OK',style:TextStyle(color:Colors.black,fontSize: 10)),
                              ),
                            ),
                          ),
                        ),

                      ],
                    ):Container(),


                    Center(

                      child: Container(
                        height: MediaQuery.sizeOf(context).height*0.8,
                        width: MediaQuery.sizeOf(context).width,
                        color: Colors.grey,
                        child: DataTable(
                          columnSpacing: 40, // Adjust the spacing between columns
                          headingRowHeight: 25, // Adjust the height of the table header
                          headingRowColor: MaterialStateColor.resolveWith((states) => Colors.white),// just the height of data rows
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black), // Add a border to the table

                          ),
                          columns: getColumns(),
                          //[



                          // DataColumn(
                          //   label: Container(
                          //       decoration: const BoxDecoration(
                          //
                          //         border: Border(
                          //           right: BorderSide(
                          //             color: Colors.grey,
                          //             width: 1.0,
                          //           ),
                          //         ),
                          //       ),
                          //       padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                          //       height: 25,
                          //       child: const Center(child: Text('Delete',style: TextStyle(fontSize: 12),))),
                          //   tooltip: 'Delete',
                          //   // Add custom styling to the table header
                          //
                          // ),





                          // ],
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
              ),
            ),
          ),
        );
      },
    );
  }
}
