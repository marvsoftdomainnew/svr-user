import 'package:flutter/material.dart';

import '../../Constants/app_colors.dart';

class OrderDetailScreen extends StatelessWidget {
  final Map<String, dynamic> order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Order Detail',
          style: TextStyle(color: AppColors.black),
        ),
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display order image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                order['image'],
                width: 150,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(
                      width: 150,
                      height: 150,
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image),
                    ),
              ),
            ),
            const SizedBox(height: 12),

            // Display order name
            Text(
              order['name'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),

            // Display order details
            Text("Order ID: ${order['orderId']}"),
            Text("Quantity: ${order['quantity']}"),
            Text("Price: ₹${order['price']}"),
            const SizedBox(height: 8),

            // Display order status and date
            Text("Status: ${order['status']}",
                style: TextStyle(
                  color: order['status'] == 'Delivered'
                      ? Colors.green
                      : Colors.orange,
                  fontWeight: FontWeight.bold,
                )),
            Text("Order Date: ${order['date']}"),
            const SizedBox(height: 20),

            // Tracking info section
            const Text(
              "Tracking Information:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),

            // Display tracking progress (you can modify this part)
            Column(
              children: [
                _buildTrackingStep("Order Placed", "2025-05-01", Colors.blue),
                _buildTrackingStep("Order Shipped", "2025-05-02", Colors.orange),
                _buildTrackingStep("Order Delivered", "2025-05-03", Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Custom method to build each tracking step
  Widget _buildTrackingStep(String status, String date, Color color) {
    return Row(
      children: [
        Icon(Icons.circle, color: color, size: 12),
        const SizedBox(width: 8),
        Text("$status - $date"),
      ],
    );
  }
}
