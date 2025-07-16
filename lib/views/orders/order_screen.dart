import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/booked_service_list_provider.dart';
import 'package:svr/viewmodels/order_list_provider.dart';
import 'package:svr/views/orders/order_detail_screen.dart';
import 'package:svr/widgets/order_and_service_card.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    Provider.of<OrderListProvider>(context, listen: false).fetchOrders();

    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index == 1) {
        final bookedProvider = Provider.of<BookedServiceListProvider>(
          context,
          listen: false,
        );
        if (bookedProvider.orders.isEmpty && !bookedProvider.isLoading) {
          bookedProvider.fetchOrders();
        }
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderListProvider>(context);
    final bookedProvider = Provider.of<BookedServiceListProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Orders",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0.5,
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
          dividerColor: Colors.transparent,
          tabs: const [Tab(text: "Orders"), Tab(text: "Booked Services")],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab 1: Product Orders
          orderProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : orderProvider.orders.isEmpty
              ? Center(
                child: Text(
                  orderProvider.message.isNotEmpty
                      ? orderProvider.message
                      : 'No orders found',
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: orderProvider.orders.length,
                itemBuilder: (context, index) {
                  final order = orderProvider.orders[index];
                  return OrderCard(
                    data: order,
                    type: OrderType.order,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OrderDetailScreen(order: order),
                        ),
                      );
                    },
                  );
                },
              ),

          // Tab 2: Booked Services
          bookedProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : bookedProvider.orders.isEmpty
              ? Center(
                child: Text(
                  bookedProvider.message.isNotEmpty
                      ? bookedProvider.message
                      : 'No services booked',
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: bookedProvider.orders.length,
                itemBuilder: (context, index) {
                  final booking = bookedProvider.orders[index];
                  return OrderCard(
                    data: booking,
                    type: OrderType.service,
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (_) => OrderDetailScreen(order: service),
                      //   ),
                      // );
                    },
                  );
                },
              ),
        ],
      ),
    );
  }
}
