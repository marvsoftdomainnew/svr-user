import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/booked_service_list_provider.dart';
import 'package:svr/viewmodels/cancel_order_controller.dart';
import 'package:svr/viewmodels/cancel_service_controller.dart';
import 'package:svr/viewmodels/order_list_provider.dart';
import 'package:svr/views/orders/order_detail_screen.dart';
import 'package:svr/widgets/order_and_service_card.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen>
    with TickerProviderStateMixin{
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    Provider.of<OrderListProvider>(context, listen: false).fetchOrders();

    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      if (_tabController.index == 0) {
        Provider.of<OrderListProvider>(context, listen: false).fetchOrders();
      } else if (_tabController.index == 1) {
        Provider.of<BookedServiceListProvider>(
          context,
          listen: false,
        ).fetchBookedServices();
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
          unselectedLabelColor: Colors.white70,
          dividerColor: Colors.transparent,
          tabs: const [Tab(text: "Orders"), Tab(text: "Booked Services")],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [

          RefreshIndicator(
            onRefresh: () async {
              await Provider.of<OrderListProvider>(
                context,
                listen: false,
              ).fetchOrders();
            },
            child:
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
                          // onCancel: () {
                          //   _showCancelConfirmation(
                          //     context,
                          //     order.id,
                          //     isOrder: true,
                          //   );
                          // },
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
          ),

          // Tab 2: Booked Services
          RefreshIndicator(
            onRefresh: () async {
              await Provider.of<BookedServiceListProvider>(
                context,
                listen: false,
              ).fetchBookedServices();
            },
            child:
                bookedProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : bookedProvider.services.isEmpty
                    ? Center(
                      child: Text(
                        bookedProvider.message.isNotEmpty
                            ? bookedProvider.message
                            : 'No services booked',
                      ),
                    )
                    : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: bookedProvider.services.length,
                      itemBuilder: (context, index) {
                        final booking = bookedProvider.services[index];
                        return OrderCard(
                          data: booking,
                          type: OrderType.service,
                          // onCancel: () {
                          //   _showCancelConfirmation(
                          //     context,
                          //     booking.id,
                          //     isOrder: false,
                          //   );
                          // },
                          onTap: () {},
                        );
                      },
                    ),
          ),
        
        ],
      ),
    );
  }
}
