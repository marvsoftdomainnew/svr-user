import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/booked_service_list_provider.dart';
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
    with TickerProviderStateMixin {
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
        ).fetchOrders();
      }
    });
  }

  void _showCancelConfirmation(BuildContext context, String bookingId) {
    final controller = Provider.of<CancelServiceController>(
      context,
      listen: false,
    );
    final reasonController = TextEditingController();
    final formKey = GlobalKey<FormState>(); // ✅ Add this

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Cancel Booking",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Reason for cancellation"),
                ),
                const SizedBox(height: 8),

                // ✅ Wrap TextFormField in a Form with GlobalKey
                Form(
                  key: formKey,
                  child: TextFormField(
                    controller: reasonController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Enter reason...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a reason.';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () async {
                          // ✅ Validate form first
                          if (!formKey.currentState!.validate()) return;

                          final reason = reasonController.text.trim();

                          Navigator.pop(context); // Close bottom sheet

                          bool success = await controller.cancelService(
                            bookingId: bookingId,
                            // .toString(),
                            description: reason,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                success
                                    ? controller.message
                                    : "Failed to cancel: ${controller.message}",
                              ),
                            ),
                          );

                          if (success) {
                            Provider.of<BookedServiceListProvider>(
                              context,
                              listen: false,
                            ).fetchOrders();
                          }
                        },
                        child: const Text(
                          "Submit",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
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
          // Tab 1: Orders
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
              ).fetchOrders();
            },
            child:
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
                          onCancel: () {
                            _showCancelConfirmation(context, booking.id);
                          },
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
