import 'package:flutter/material.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  // Dummy list of orders
  final List<Map<String, dynamic>> orders = [
    {
      'image': 'https://via.placeholder.com/80',
      'name': 'AquaSure RO+UV Water Purifier',
      'orderId': '#ORD123456',
      'quantity': 1,
      'price': 7999,
      'status': 'Delivered',
      'date': '2025-05-01'
    },
    {
      'image': 'https://via.placeholder.com/80',
      'name': 'Kent Grand Plus RO Purifier',
      'orderId': '#ORD123457',
      'quantity': 1,
      'price': 10500,
      'status': 'Shipped',
      'date': '2025-05-04'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
      ),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet'))
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      order['image'],
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order['name'],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(order['orderId'],
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text("Quantity: ${order['quantity']}"),
                        Text("Price: ₹${order['price']}"),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Status: ${order['status']}",
                                style: TextStyle(
                                    color: order['status'] == 'Delivered'
                                        ? Colors.green
                                        : Colors.orange,
                                    fontWeight: FontWeight.bold)),
                            Text(order['date'],
                                style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
