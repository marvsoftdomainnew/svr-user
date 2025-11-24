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

class _OrderScreenState extends State<OrderScreen> {
  String selectedTab = "orders";
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<OrderListProvider>(context, listen: false).fetchOrders();
      Provider.of<BookedServiceListProvider>(context, listen: false)
          .fetchBookedServices();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _tabOption(String label, String mode) {
    final isSelected = selectedTab == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = mode;
            _pageController.animateToPage(
              mode == "orders" ? 0 : 1,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
            );
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.primary),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.primary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderListProvider>(context);
    final bookedProvider = Provider.of<BookedServiceListProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Orders",
          style: TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0.5,
        automaticallyImplyLeading: false,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                _tabOption("Orders", "orders"),
                const SizedBox(width: 10),
                _tabOption("Booked Services", "services"),
              ],
            ),
          ),

          Expanded(
            child: PageView(
              controller: _pageController,
              // physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  selectedTab = index == 0 ? "orders" : "services";
                });
              },
              children: [
                // ORDERS TAB
                RefreshIndicator(
                  onRefresh: () async {
                    await Provider.of<OrderListProvider>(context,
                            listen: false)
                        .fetchOrders();
                  },
                  child: orderProvider.isLoading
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
                              physics:
                                  const AlwaysScrollableScrollPhysics(),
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
                                        builder: (_) =>
                                            OrderDetailScreen(order: order),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                ),

                // SERVICES TAB
                RefreshIndicator(
                  onRefresh: () async {
                    await Provider.of<BookedServiceListProvider>(context,
                            listen: false)
                        .fetchBookedServices();
                  },
                  child: bookedProvider.isLoading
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
                              physics:
                                  const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.all(12),
                              itemCount: bookedProvider.services.length,
                              itemBuilder: (context, index) {
                                final booking =
                                    bookedProvider.services[index];
                                return OrderCard(
                                  data: booking,
                                  type: OrderType.service,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => OrderDetailScreen(
                                          booking: booking,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
