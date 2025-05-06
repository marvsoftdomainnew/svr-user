import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:svr/views/dashboard/home_screen.dart';
import 'package:svr/views/edit_profile_screen.dart';
import 'package:svr/views/order_screen.dart'; // Assuming this is your profile screen

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0; // To keep track of the selected item

  // A list of pages or content for each tab
  final List<Widget> _pages = [
    HomeScreen(),
    Center(child: Text("Transaction Content", style: TextStyle(fontSize: 24))),
    OrderScreen(),
    Center(child: Text("Service Content", style: TextStyle(fontSize: 24))),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
        statusBarColor: Theme.of(context).primaryColor, // status bar color
    statusBarIconBrightness: Brightness.dark, // icon color on status bar
    ),
    child: Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.only(top: 24, left: 16, right: 16), // padding for status bar & content
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "SVR",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.account_circle, color: Colors.black),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => EditProfileScreen(),
                  ));
                },
              )
            ],
          ),
        ),
      ),
      body: _pages[_selectedIndex], // Display the selected page content
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money), // Using attach_money for transaction
            label: 'Transaction',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Order',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build), // Using build for service
            label: 'Service',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor, // Color for selected item
        unselectedItemColor: Colors.grey, // Color for unselected items
        onTap: _onItemTapped, // Handle item taps
        type: BottomNavigationBarType.fixed, // Prevents items from shifting
      ),
    ));
  }
}