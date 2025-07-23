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
    final orderItem =
        order.orderItems.isNotEmpty ? order.orderItems.first : null;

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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            children: [
              if (orderItem != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, __, ___) => Container(
                          height: 180,
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image),
                        ),
                  ),
                ),
              const SizedBox(height: 24),

              _buildDetailRow(
                "Status",
                '${order.status[0].toUpperCase()}${order.status.substring(1).toLowerCase()}',
                badgeColor: _getStatusColor(order.status),
              ),
              _buildDetailRow("Order No", order.orderNo, isBold: true),

              if (order.status == 'cancelled') ...[
                _buildDetailRow("Cancelled By", order.cancelledBy),
                _buildDetailRow("Cancelled Reason", order.reason),
              ],
              _buildDetailRow("Payment Mode", order.payMode),
              _buildDetailRow(
                "Payment Done",
                order.isPaymentDone == 1 ? 'Yes' : 'No',
              ),
              if (orderItem != null) ...[
                const SizedBox(height: 24),
                const Divider(thickness: 1),

                // const SizedBox(height: 16),
                Card(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Price Details",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Quantity"),
                            Text(orderItem.quantity.toString()),
                          ],
                        ),
                        const SizedBox(height: 4),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Price (items)"),
                            Text("₹${orderItem.price}"),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Discount"),
                            Text(
                              "₹${orderItem.discountAmount}",
                              style: const TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("GST"),
                            Text(
                              "₹${orderItem.gstAmount}",
                              style: const TextStyle(color: Colors.blue),
                            ),
                          ],
                        ),
                        const Divider(thickness: 1.2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Total Amount",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "₹${orderItem.grossAmount}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String title,
    String? value, {
    Color? badgeColor,
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 4,
            child:
                badgeColor != null
                    ? Chip(
                      label: Text(
                        value ?? '-',
                        style: TextStyle(
                          color: badgeColor,
                          fontWeight:
                              isBold ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      backgroundColor: badgeColor.withOpacity(0.1),
                      side: BorderSide(color: badgeColor),
                    )
                    : Text(
                      value ?? '-',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            isBold ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'accepted':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      case 'verified':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}
