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

  final int _maxWords = 100;
  int _currentWordCount = 0;

  int _wordCount(String text) {
    return text
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .length;
  }

  void _showCancelConfirmation(
    BuildContext context,
    String id, {
    required bool isOrder,
  }) {
    final serviceController = Provider.of<CancelServiceController>(
      context,
      listen: false,
    );
    final orderController = Provider.of<CancelOrderController>(
      context,
      listen: false,
    );

    final reasonController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Cancel Reason',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextFormField(
                      controller: reasonController, // 🔧 ADD THIS
                      maxLines: 4,
                      maxLength: 50,
                      decoration: InputDecoration(
                        hintText: 'Write your comment here...',
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.all(16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a cancellation reason.';
                        }
                        return null;
                      },
                      onChanged: (text) {
                        final words = _wordCount(text);
                        setState(() => _currentWordCount = words);
                        if (words > _maxWords) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Maximum 50 characters allowed.",
                              ), // also correct typo: "chartors"
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    ),

                    // TextFormField(
                    //   maxLines: 4,
                    //   maxLength: 50, // Approx. 100 words
                    //   decoration: InputDecoration(
                    //     hintText: 'Write your comment here...',
                    //     fillColor: Colors.white,
                    //     filled: true,
                    //     contentPadding: const EdgeInsets.all(16),
                    //     border: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(12),
                    //       borderSide: BorderSide(color: Colors.grey.shade300),
                    //     ),
                    //   ),
                    //   onChanged: (text) {
                    //     final words = _wordCount(text);
                    //     setState(() => _currentWordCount = words);
                    //     if (words > _maxWords) {
                    //       ScaffoldMessenger.of(context).showSnackBar(
                    //         const SnackBar(
                    //           content: Text("Maximum 50 chartors allowed."),
                    //           backgroundColor: Colors.red,
                    //         ),
                    //       );
                    //     }
                    //   },
                    // ),
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Close"),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                              ),
                              onPressed: () async {
                                if (!formKey.currentState!.validate()) return;
                                final reason = reasonController.text.trim();
                                bool success = false;

                                if (isOrder) {
                                  success = await orderController.cancelOrder(
                                    OrderId: id,
                                    reason: reason,
                                  );
                                } else {
                                  success = await serviceController
                                      .cancelService(
                                        bookingId: id,
                                        reason: reason,
                                      );
                                }

                                final msg =
                                    isOrder
                                        ? orderController.message
                                        : serviceController.message;
                                if (success) {
                                  if (isOrder) {
                                    Provider.of<OrderListProvider>(
                                      context,
                                      listen: false,
                                    ).fetchOrders();
                                  } else {
                                    Provider.of<BookedServiceListProvider>(
                                      context,
                                      listen: false,
                                    ).fetchBookedServices();
                                  }

                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(
                                    context,
                                  ).showSnackBar(SnackBar(content: Text(msg)));
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Failed to cancel: $msg"),
                                    ),
                                  );
                                }
                              },
                              child: const Text(
                                "Confirm Cancel",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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
                          onCancel: () {
                            _showCancelConfirmation(
                              context,
                              order.id,
                              isOrder: true,
                            );
                          },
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
                          onCancel: () {
                            _showCancelConfirmation(
                              context,
                              booking.id,
                              isOrder: false,
                            );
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
