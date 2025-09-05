import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart'; // 👈 Import this
import 'package:svr/views/dashboard/home_screen.dart';
import 'package:svr/views/services/service_screen.dart';
import 'package:svr/views/dashboard/cart_screen.dart';
import 'package:svr/views/orders/order_screen.dart';
import 'package:svr/views/transation_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  DateTime? lastBackPressed;

  final List<Widget> _pages = const [
    // HomePageModern(),
    HomeScreen(),
    ServiceScreen(),
    CartScreen(),
    OrderScreen(),
    // TransationScreen(),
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
    return WillPopScope(
      onWillPop: () async {
        final now = DateTime.now();
        if (lastBackPressed == null ||
            now.difference(lastBackPressed!) > const Duration(seconds: 2)) {
          lastBackPressed = now;
          Fluttertoast.showToast(
            msg: 'Press back again to exit',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
          );
          return false;
        }
        return true;
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
        child: Scaffold(
          body: _pages[_selectedIndex],
          bottomNavigationBar: SafeArea(
            child: BottomNavigationBar(
              elevation: 0,
              backgroundColor: Colors.white,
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
                  icon: Icon(Icons.miscellaneous_services_outlined),
                  activeIcon: Icon(Icons.miscellaneous_services),
                  label: 'Service',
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
                // BottomNavigationBarItem(
                //   icon: Icon(Icons.attach_money_outlined),
                //   activeIcon: Icon(Icons.attach_money),
                //   label: 'Transaction',
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
