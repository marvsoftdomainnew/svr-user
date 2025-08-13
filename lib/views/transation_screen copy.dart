import 'package:flutter/material.dart';
import 'package:svr/Constants/app_colors.dart';

class TransationScreen extends StatefulWidget {
  const TransationScreen({super.key});

  @override
  State<TransationScreen> createState() => _TransationScreenState();
}

class _TransationScreenState extends State<TransationScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  // @override
  // void initState() {
  //   super.initState();
  //   // Provider.of<OrderListProvider>(context, listen: false).fetchOrders();

  //   _tabController = TabController(length: 2, vsync: this);
  //   _tabController.addListener(() {
  //     if (_tabController.indexIsChanging) return;

  //     // if (_tabController.index == 0) {
  //     //   Provider.of<OrderListProvider>(context, listen: false).fetchOrders();
  //     // } else if (_tabController.index == 1) {
  //     //   Provider.of<BookedServiceListProvider>(
  //     //     context,
  //     //     listen: false,
  //     //   ).fetchOrders();
  //     // }
  //   });
  // }

  final List<Map<String, dynamic>> transactions = [
    {
      'name': 'Kent Grand Plus RO Purifier',
      'type': 'Order',
      'orderId': '#ORD123456',
      'status': 'Delivered',
      'date': '2025-05-01',
    },
    {
      'name': 'RO Filter Replacement',
      'type': 'Booking',
      'orderId': '#BK123987',
      'status': 'Scheduled',
      'date': '2025-05-06',
    },
    {
      'name': 'RO Repair Service',
      'type': 'Booking',
      'orderId': '#BK123456',
      'status': 'Completed',
      'date': '2025-04-30',
    },
  ];
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,

        title: Text(
          "Transactions",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0.5,
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          dividerColor: Colors.transparent,
          tabs: const [
            Tab(text: "Orders Transactions"),
            Tab(text: "Service Transactions"),
          ],
        ), // 🔥 hides the back button
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: transactions.length,
          itemBuilder: (context, index) {
            final tx = transactions[index];
            return Card(
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.only(bottom: 5, top: 10),
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top row: name and type
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          tx['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.black,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color:
                                tx['type'] == 'Order'
                                    ? Colors.blue[100]
                                    : Colors.orange[100],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            tx['type'],
                            style: TextStyle(
                              fontSize: 12,
                              color:
                                  tx['type'] == 'Order'
                                      ? Colors.blue
                                      : Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Bottom row: orderId, status, date
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "ID: ${tx['orderId']}",
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          tx['status'],
                          style: TextStyle(
                            fontSize: 13,
                            color:
                                tx['status'] == 'Delivered' ||
                                        tx['status'] == 'Completed'
                                    ? Colors.green
                                    : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          tx['date'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
