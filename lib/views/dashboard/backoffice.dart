
import 'package:flutter/material.dart';
import 'package:topinv/views/dashboard/accounts.dart';
import 'package:topinv/views/dashboard/dashboard.dart';
import 'package:topinv/views/dashboard/masterscreen.dart';
// import 'package:topinv/views/dashboard/reports.dart';
import 'package:topinv/views/dashboard/settings.dart';
import 'package:topinv/views/dashboard/transaction.dart';

import 'homescreen.dart';


class BackOfficeScreen extends StatefulWidget {
  const BackOfficeScreen({Key? key}) : super(key: key);

  @override
  State<BackOfficeScreen> createState() => _BackOfficeScreenState();
}

class _BackOfficeScreenState extends State<BackOfficeScreen> {
  List<Widget> pages = const [
    MasterScreen(),
    TransactionsScreen(),
    // ReportsScreen(),
    AccountsScreen(),
    SettingsScreen(),
    DashboardScreen()
  ];
  int _selectedIndex = 0;
  int _hoveredIndex = -1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:  Color(0xFF808080),
      appBar:  AppBar(
        backgroundColor: Colors.transparent, // Set the background color of the AppBar to transparent
        automaticallyImplyLeading: false,
        elevation: 0, // Remove the shadow
        toolbarHeight: 50.0, // Height of the app bar
        title: Padding(
          padding: const EdgeInsets.only(left:13.0),
          child: Container(
            color: Colors.black,
            height: 50,
            width: 130,
            //padding: EdgeInsets.only(left: 20.0),
            child: Image.asset('assets/images/logo6.png'),
          ),
        ), // Replace with the actual image path
        actions: [
          Container(
            height: 58,
            width: 55,
            decoration: BoxDecoration(
              // color:Color.fromARGB(255, 66, 3, 3),

              // gradient: LinearGradient(
              //   colors: [
              //     Color.fromRGBO(214, 232, 254, 1.0),
              //     Color.fromRGBO(186, 213, 252, 1.0),
              //   ],
              //   // stops: [0.0, 0.5, 1.0], // Adjust the stops to control the mixing point
              //   begin: Alignment.topCenter,
              //   end: Alignment.bottomCenter,
              // ),
            ),
            child: InkWell(
              onTap: () {
                // _hideWindow();
                Navigator.of(context).pop();
              },
              child: Image.asset(
                'assets/images/minus.png', // Replace 'your_image_file_name.png' with your actual image file name.
                // width:
                // 22.0, // Set the width to match the icon size (adjust this value as needed).
                // height:
                // 22.0, // Set the height to match the icon size (adjust this value as needed).
              ),
            ),
          ),

          Container(
            height: 58,
            width: 55,
            decoration: BoxDecoration(
              // color:Color.fromARGB(255, 66, 3, 3),

              // gradient: LinearGradient(
              //   colors: [
              //     Color.fromRGBO(214, 232, 254, 1.0),
              //     Color.fromRGBO(186, 213, 252, 1.0),
              //   ],
              //   // stops: [0.0, 0.5, 1.0], // Adjust the stops to control the mixing point
              //   begin: Alignment.topCenter,
              //   end: Alignment.bottomCenter,
              // ),
            ),
            child: InkWell(
              onTap: () {
                //showShutDownModal(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const HomeScreen()),
                );
                //  Navigator.of(context).pop();
              },
              child: Image.asset(
                'assets/images/sales21.png', // Replace 'your_image_file_name.png' with your actual image file name.
                // width:
                // 24.0, // Set the width to match the icon size (adjust this value as needed).
                // height:
                // 24.0, // Set the height to match the icon size (adjust this value as needed).
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.only(left:30.0),
        child: Row(
          children: [
            Container(
              //padding: const EdgeInsets.only(right:0.0),
              width: 130.0, // Set the desired width of the NavigationRail
              color: const Color(0xFF1E3D5C),
              child: NavigationRail(
                backgroundColor: const Color(0xFF1E3D5C),
                selectedIndex: _selectedIndex,
                onDestinationSelected: _onItemTapped,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  NavigationRailDestination(
                    icon: Align(
                      alignment:Alignment.bottomRight,
                      child: Container(
                          width: 130,
                          height: 45,
                          color: _selectedIndex == 0
                              ? Colors.white
                              : Colors.transparent,
                          child: Image.asset('assets/images/b1.png')),
                    ),
                    label: Container(
                        width: 130,
                        height: 20,
                        color: _selectedIndex == 0
                            ? Colors.white
                            : Colors.transparent,
                        child: Align(
                            alignment: Alignment.center,
                            child: Text('Masters',style: TextStyle(color: _selectedIndex == 0?Colors.black87:Colors.white,fontSize:  _selectedIndex == 0
                                ? 13:12,fontWeight:  _selectedIndex == 0
                                ? FontWeight.w800:FontWeight.w400),))),
                  ),
                  NavigationRailDestination(
                    icon: Align(
                      alignment:Alignment.bottomRight,
                      child: Container(
                          width: 130,
                          height: 45,
                          color: _selectedIndex == 1
                              ? Colors.white
                              : Colors.transparent,
                          child: Image.asset('assets/images/b2.png')),
                    ),
                    label: Container(
                        width: 130,
                        height: 20,
                        color: _selectedIndex == 1
                            ? Colors.white
                            : Colors.transparent,
                        child: Align(
                            alignment: Alignment.center,
                            child: Text('Inventory',style: TextStyle(color: _selectedIndex == 1?Colors.black87:Colors.white,fontSize:  _selectedIndex == 1
                                ? 13:12,fontWeight:  _selectedIndex == 1
                                ? FontWeight.w800:FontWeight.w400),))),
                  ),
                  NavigationRailDestination(
                    icon: Align(
                      alignment:Alignment.bottomRight,
                      child: Container(
                          width: 130,
                          height: 45,
                          color: _selectedIndex == 2
                              ? Colors.white
                              : Colors.transparent,
                          child: Image.asset('assets/images/b3.png')),
                    ),
                    label: Container(
                        width: 130,
                        height: 20,
                        color: _selectedIndex == 2
                            ? Colors.white
                            : Colors.transparent,
                        child: Align(
                            alignment: Alignment.center,
                            child: Text('Accounts',style: TextStyle(color: _selectedIndex == 2?Colors.black87:Colors.white,fontSize:  _selectedIndex == 2
                                ? 13:12,fontWeight:  _selectedIndex == 2
                                ? FontWeight.w800:FontWeight.w400),))),
                  ),
                  NavigationRailDestination(
                    icon: Align(
                      alignment:Alignment.bottomRight,
                      child: Container(
                          width: 130,
                          height: 45,
                          color: _selectedIndex == 3
                              ? Colors.white
                              : Colors.transparent,
                          child: Image.asset('assets/images/b4.png')),
                    ),
                    label: Container(
                        width: 130,
                        height: 20,
                        color: _selectedIndex == 3
                            ? Colors.white
                            : Colors.transparent,
                        child: Align(
                            alignment: Alignment.center,
                            child: Text('Settings',style: TextStyle(color: _selectedIndex == 3?Colors.black87:Colors.white,fontSize:  _selectedIndex == 3
                                ? 13:12,fontWeight:  _selectedIndex == 3
                                ? FontWeight.w800:FontWeight.w400),))),
                  ),
                  NavigationRailDestination(
                    icon: Align(
                      alignment:Alignment.bottomRight,
                      child: Container(
                          width: 130,
                          height: 45,
                          color: _selectedIndex == 4
                              ? Colors.white
                              : Colors.transparent,
                          child: Image.asset('assets/images/b5.png')),
                    ),
                    label: Container(
                        width: 130,
                        height: 20,
                        color: _selectedIndex == 4
                            ? Colors.white
                            : Colors.transparent,
                        child: Align(
                            alignment: Alignment.center,
                            child: Text('Dashboard',style: TextStyle(color: _selectedIndex == 4?Colors.black87:Colors.white,fontSize:  _selectedIndex == 4
                                ? 13:12,fontWeight:  _selectedIndex == 4
                                ? FontWeight.w800:FontWeight.w400),))),
                  ),
                ],
              ),
            ),
            Expanded(
              child: pages[_selectedIndex],
            ),
          ],
        ),
      ),



    );
  }

}
