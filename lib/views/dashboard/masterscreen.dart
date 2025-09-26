import 'package:flutter/material.dart';

import '../backoffice/masterdetails.dart';
class MasterScreen extends StatefulWidget {
  const MasterScreen({super.key});

  @override
  State<MasterScreen> createState() => _MasterScreenState();
}

class _MasterScreenState extends State<MasterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: const Text('Masters'),
      ),
      body: Column(
        children: [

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
              _buildButton('Customer'),
              _buildButton('Bank'),
              _buildButton('Taxes'),

            ],
          ),
          Row(
            children: [
              _buildButton('Expense Types'),
              _buildButton('Branches'),



            ],
          )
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

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  DetailsScreen(action:value)),
                );
              },

              child: Text(value, style:TextStyle(fontSize: 12.0,color: Colors.grey[300])),

            ),
          ],
        ),
      ),
    );
  }
}
