import 'package:flutter/material.dart';
import 'package:topinv/views/backoffice/masterdetails.dart';

import '../backoffice/accounts.dart';

class AccountsScreen extends StatefulWidget {
  const AccountsScreen({super.key});

  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: const Text("Accounts"),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  "Accounts Master",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          Row(
            children: [
              _buildButton('Expense Types'),
              _buildButton('Bank'),
              _buildButton('Supplier'),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  "Accounts Transactions",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),

                // _buildButton('Local Purchase Order'),
              ],
            ),
          ),
          Row(
            children: [
              _buildButton('Payables'),
              _buildButton('Receivables'),
              _buildButton('Expenses'),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  "Accounts Reports",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),

                // _buildButton('Local Purchase Order'),
              ],
            ),
          ),
          Row(
            children: [
              _buildButton('Detailed Payments'),
              _buildButton('Payment Summary'),
              _buildButton('Payments (Daily)'),
              _buildButton('Supplier Reports'),
            ],
          ),
          Row(
            children: [
              _buildButton('Detailed Receivables'),
              _buildButton('Receivable Summary'),
              _buildButton('Receivables (Datewise)'),
              _buildButton('Customer Report'),
            ],
          ),
          Row(
            children: [
              _buildButton('Detailed Expenses'),
              _buildButton('Expenses Summary'),
              _buildButton('Expenses (Datewise)'),
              _buildButton('Expenses & Income'),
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
              onPressed: () {
                if (value == 'Expense Types' ||
                    value == 'Bank' ||
                    value == 'Supplier') {
                  print("itemsssssssssssssssssssssssss");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => DetailsScreen(action: value)),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>  SalesReportScreen()),
                  );
                }
              },
              child: Text(value,
                  style: TextStyle(fontSize: 12.0, color: Colors.grey[300])),
            ),
          ],
        ),
      ),
    );
  }
}
