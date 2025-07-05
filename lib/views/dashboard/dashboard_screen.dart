import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/views/dashboard/cart_screen.dart';
import 'package:svr/views/dashboard/home_screen.dart';
import 'package:svr/views/orders/order_screen.dart';
import 'package:svr/views/services/service_screen.dart';
import 'package:svr/views/transation_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(), // Index 0
    TransationScreen(), // Index 1
    CartScreen(), // Index 2
    OrderScreen(), // Index 3
    ServiceScreen(), // Index 4 ✅ TOTAL = 5 pages
  ];

  void _onItemTapped(int index) {
    if (index < _pages.length) {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: _pages[_selectedIndex], // ✅ Safe because index always in range
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: Colors.grey,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.attach_money_outlined),
                activeIcon: Icon(Icons.attach_money),
                label: 'Transaction',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.card_travel_outlined),
                activeIcon: Icon(Icons.card_travel),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                activeIcon: Icon(Icons.shopping_cart),
                label: 'Order',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.miscellaneous_services_outlined),
                activeIcon: Icon(Icons.miscellaneous_services),
                label: 'Service',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
