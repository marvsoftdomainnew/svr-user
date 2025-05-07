import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:svr/assets/app_colors.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/views/dashboard/home_screen.dart';
import 'package:svr/views/profile/edit_profile_screen.dart';
import 'package:svr/views/orders/order_screen.dart';
import 'package:svr/views/services/service_screen.dart';
import 'package:svr/views/transation_screen.dart';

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
    TransationScreen(),
    OrderScreen(),
    ServiceScreen(),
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
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            // color: AppColors.lighterPrimary,
            padding: const EdgeInsets.only(top: 35, left: 16, right: 16),
            // padding for status bar & content
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "SVR",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.lighterPrimary,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.person, color: Colors.black),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.profile);
                    },
                  ),
                )

              ],
            ),
          ),
        ),
        body: _pages[_selectedIndex], // Display the selected page content
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.attach_money),
              // Using attach_money for transaction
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
          selectedItemColor: Theme.of(context).primaryColor,
          // Color for selected item
          unselectedItemColor: Colors.grey,
          // Color for unselected items
          onTap: _onItemTapped,
          // Handle item taps
          type: BottomNavigationBarType.fixed, // Prevents items from shifting
        ),
      ),
    );
  }
}
