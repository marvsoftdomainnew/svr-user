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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (orderItem != null)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) => Container(
                          width: double.infinity,
                          height: 160,
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image),
                        ),
                  ),
                ),
              ),
            const SizedBox(height: 20),

            _buildDetailCard([
               _buildDetailRow(
                "Status",
                '${order.status[0].toUpperCase()}${order.status.substring(1).toLowerCase()}',
                badgeColor: _getStatusColor(order.status),
              ),
              if(order.status == 'cancelled') ...[
                _buildDetailRow("Cancelled By", order.cancelledBy),
                _buildDetailRow("Cancelled Reason", order.reason),
              ],
              _buildDetailRow("Order No", order.orderNo),
              _buildDetailRow("Total Amount", "₹${order.amount}"),
              _buildDetailRow("Payment Mode", order.payMode),
              _buildDetailRow(
                "Payment Done",
                order.isPaymentDone == 1 ? 'Yes' : 'No',
              ),
             
            ]),

            if (orderItem != null) ...[
              const SizedBox(height: 16),
              _buildDetailCard([
                _buildDetailRow("Quantity", orderItem.quantity.toString()),
                _buildDetailRow("Price", "₹${orderItem.price}"),
                _buildDetailRow("Discount", "₹${orderItem.discountAmount}"),
                _buildDetailRow("GST", "₹${orderItem.gstAmount}"),
                _buildDetailRow("Total", "₹${orderItem.grossAmount}"),
              ]),
            ],

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(List<Widget> children) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }

  Widget _buildDetailRow(String title, String? value, {Color? badgeColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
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
                        style: TextStyle(color: badgeColor),
                      ),
                      backgroundColor: badgeColor.withOpacity(0.1),
                      side: BorderSide(color: badgeColor),
                    )
                    : Text(value ?? '-', style: const TextStyle(fontSize: 14)),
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
