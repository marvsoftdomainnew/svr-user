import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/models/response/order_list_response.dart';
import 'package:svr/Constants/app_colors.dart';

import '../../viewmodels/booked_service_list_provider.dart';
import '../../viewmodels/cancel_order_controller.dart';
import '../../viewmodels/cancel_service_controller.dart';
import '../../viewmodels/order_list_provider.dart';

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

                    // Reason input
                    TextFormField(
                      controller: reasonController,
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
                              content: Text("Maximum 50 characters allowed."),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Close"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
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
                                success = await serviceController.cancelService(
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
  Widget build(BuildContext context) {
    final orderItem = order.orderItems.isNotEmpty ? order.orderItems.first : null;

    final statusLower = (order.status ?? '').toLowerCase();
    final canCancel = statusLower != 'cancelled' && statusLower != 'shipped';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: const Text(
          'Order Detail',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 1,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (orderItem != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 200,
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image, size: 40),
                    ),
                  ),
                ),
              const SizedBox(height: 20),

              // Order status card
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildDetailRow(
                        "Status",
                        '${order.status[0].toUpperCase()}${order.status.substring(1).toLowerCase()}',
                        badgeColor: _getStatusColor(order.status),
                      ),
                      _buildDetailRow("Order No", order.orderNo, isBold: true),
                      
                      _buildDetailRow("Payment Mode", order.payMode),
                      _buildDetailRow(
                        "Payment Done",
                        order.isPaymentDone == 1 ? 'Yes' : 'No',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              if (orderItem != null)
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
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
                        const SizedBox(height: 12),
                        _priceRow("Quantity", orderItem.quantity.toString()),
                        _priceRow("Price (items)", "₹${orderItem.price}"),
                        _priceRow(
                          "Discount",
                          "₹${orderItem.discountAmount}",
                          color: Colors.green,
                        ),
                        _priceRow(
                          "GST",
                          "₹${orderItem.gstAmount}",
                          color: Colors.blue,
                        ),
                        const Divider(),
                        _priceRow(
                          "Total Amount",
                          "₹${orderItem.grossAmount}",
                          bold: true,
                          color: Colors.green,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),

      // ✅ Sticky Cancel button at bottom
      bottomNavigationBar: canCancel
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    _showCancelConfirmation(context, order.id, isOrder: true);
                  },
                  icon: const Icon(Icons.cancel_outlined, color: Colors.white),
                  label: const Text(
                    "Cancel Order",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }

  Widget _priceRow(
    String title,
    String value, {
    bool bold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              color: color ?? Colors.black,
            ),
          ),
        ],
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
