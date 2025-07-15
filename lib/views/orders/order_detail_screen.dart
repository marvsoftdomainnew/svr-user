import 'package:flutter/material.dart';
import 'package:svr/models/response/order_list_response.dart';
import 'package:svr/Constants/app_colors.dart';

class OrderDetailScreen extends StatefulWidget {
  final Order order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  late Order order;

  @override
  void initState() {
    super.initState();
    order = widget.order;
  }

  @override
  Widget build(BuildContext context) {
    final orderItem = order.orderItems.isNotEmpty ? order.orderItems.first : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: const Text(
          'Order Detail',
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (orderItem != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  // Placeholder image (replace with real one if available)
                  'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 150,
                    height: 150,
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image),
                  ),
                ),
              ),
            const SizedBox(height: 12),

            Text(
              "Order No: ${order.orderNo}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),

            Text("Amount: ₹${order.amount}"),
            Text("Payment Mode: ${order.payMode}"),
            Text("Status: ${order.status}"),
            Text("Payment Done: ${order.isPaymentDone == 1 ? 'Yes' : 'No'}"),
            const SizedBox(height: 8),

            if (orderItem != null) ...[
              Text("Product ID: ${orderItem.productId}"),
              Text("Quantity: ${orderItem.quantity}"),
              Text("Price: ₹${orderItem.price}"),
              Text("Discount: ₹${orderItem.discountAmount}"),
              Text("GST: ₹${orderItem.gstAmount}"),
              Text("Total: ₹${orderItem.grossAmount}"),
            ],
            const SizedBox(height: 20),

            const Text(
              "Tracking Information:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),

            Column(
              children: [
                _buildTrackingStep("Order Placed", order.createdAt.split("T").first, Colors.blue),
                _buildTrackingStep("Order Confirmed", order.createdAt.split("T").first, Colors.orange),
                _buildTrackingStep("Order Pending", order.createdAt.split("T").first, Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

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
