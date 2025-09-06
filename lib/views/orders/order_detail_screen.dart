import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/models/response/order_list_response.dart';
import 'package:svr/Constants/app_colors.dart';

import '../../models/response/booked_services_response.dart';
import '../../viewmodels/booked_service_list_provider.dart';
import '../../viewmodels/cancel_order_controller.dart';
import '../../viewmodels/cancel_service_controller.dart';
import '../../viewmodels/order_list_provider.dart';

class OrderDetailScreen extends StatefulWidget {
  final Order? order;
  final ServiceBooking? booking;

  const OrderDetailScreen({super.key, this.order, this.booking});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  Order? order;
  ServiceBooking? booking;

  @override
  void initState() {
    super.initState();
    order = widget.order;
    booking = widget.booking;
  }

  final int _maxWords = 100;
  int _currentWordCount = 0;

  int _wordCount(String text) =>
      text.trim().split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;

  void _showCancelConfirmation(
    BuildContext context,
    String id, {
    required bool isOrder,
  }) {
    final serviceController =
        Provider.of<CancelServiceController>(context, listen: false);
    final orderController =
        Provider.of<CancelOrderController>(context, listen: false);

    final reasonController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Cancel Reason',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
                    validator: (value) => (value == null || value.trim().isEmpty)
                        ? 'Please enter a cancellation reason.'
                        : null,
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
                            bool success = isOrder
                                ? await orderController.cancelOrder(
                                    OrderId: id, reason: reason)
                                : await serviceController.cancelService(
                                    bookingId: id, reason: reason);

                            final msg = isOrder
                                ? orderController.message
                                : serviceController.message;

                            if (success) {
                              if (isOrder) {
                                Provider.of<OrderListProvider>(context,
                                        listen: false)
                                    .fetchOrders();
                              } else {
                                Provider.of<BookedServiceListProvider>(context,
                                        listen: false)
                                    .fetchBookedServices();
                              }

                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(msg)),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Failed to cancel: $msg")),
                              );
                            }
                          },
                          child: const Text(
                            "Confirm Cancel",
                            style: TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold),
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (order != null) {
      return _buildOrderUI(context, order!);
    } else if (booking != null) {
      return _buildServiceUI(context, booking!.service);
    }
    return const Scaffold(body: Center(child: Text("No data available")));
  }

  Widget _buildOrderUI(BuildContext context, Order order) {
    final statusLower = (order.status ?? '').toLowerCase();
    final canCancel = statusLower != 'cancelled' && statusLower != 'shipped';
    final orderItem =
        order.orderItems.isNotEmpty ? order.orderItems.first : null;

    return Scaffold(
      appBar: _buildAppBar("Order Details"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Order ID - ${order.orderNo}",
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 12),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: order.orderItems.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final item = order.orderItems[index];
                  return _buildOrderItem(order, item);
                },
              ),
              const SizedBox(height: 20),

              if (orderItem != null)
                _buildPriceDetails(
                  quantity: orderItem.quantity,
                  price: double.tryParse(order.amount) ?? 0,
                  total: double.tryParse(order.amount) ?? 0,
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar:
          _buildCancelButton(context, order.id, canCancel, isOrder: true),
    );
  }

  Widget _buildOrderItem(Order order, OrderItem item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildImage(),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (order.status == 'cancelled') ...[
                _buildDetailRow("Cancelled By", order.cancelledBy),
                _buildDetailRow("Reason", order.reason),
                const SizedBox(height: 6),
              ],
              const SizedBox(height: 6),
              Text(
                item.product?.name ?? "Product",
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Text(
                item.quantity.toString(),
                style: TextStyle(
                    fontSize: 16, color: _getStatusColor(order.status)),
              ),
              Text(item.product?.salePrice ?? "0"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServiceUI(BuildContext context, Service service) {
    final statusLower = booking?.status?.toLowerCase() ?? '';
    final canCancel = statusLower != 'completed' && statusLower != 'cancelled';

    return Scaffold(
      appBar: _buildAppBar("Service Details"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(service.name ?? "Service",
                style: TextStyle(fontSize: 14, color: Colors.grey[600])),
            const SizedBox(height: 12),
            _buildServiceCard(service),
            const SizedBox(height: 20),
            _buildPriceDetails(
              quantity: 1,
              price: double.tryParse(service.rate) ?? 0,
              total: double.tryParse(service.rate) ?? 0,
            ),
          ],
        ),
      ),
      bottomNavigationBar: canCancel
          ? _buildCancelButton(context, service.id, canCancel, isOrder: false)
          : null,
    );
  }

  AppBar _buildAppBar(String title) {
    return AppBar(
      backgroundColor: AppColors.primary,
      centerTitle: true,
      title: Text(title,
          style: const TextStyle(
              color: AppColors.white, fontWeight: FontWeight.bold)),
      elevation: 1,
    );
  }

  Widget _buildServiceCard(Service service) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(service.name ?? "Unknown Service",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("₹${service.rate}",
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold)),
                Text(booking?.status ?? "",
                    style: TextStyle(
                        fontSize: 13, color: _getStatusColor(booking?.status))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceDetails({
    int? quantity,
    required double price,
    double? discount,
    double? gst,
    required double total,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Price Details",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            if (quantity != null && quantity > 0)
              _priceRow("Quantity", quantity.toString()),
            _priceRow("Price (items)", "₹$price"),
            if (discount != null && discount > 0)
              _priceRow("Discount", "₹$discount", color: Colors.green),
            if (gst != null && gst > 0)
              _priceRow("GST", "₹$gst", color: Colors.blue),
            const Divider(),
            _priceRow("Total Amount", "₹$total",
                bold: true, color: Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _buildCancelButton(
    BuildContext context,
    String id,
    bool canCancel, {
    bool isOrder = true,
  }) {
    if (!canCancel) return const SizedBox.shrink();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () =>
              _showCancelConfirmation(context, id, isOrder: isOrder),
          icon: const Icon(Icons.cancel_outlined, color: Colors.white),
          label: const Text("Cancel",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
        ),
      ),
    );
  }

  Widget _priceRow(String title, String value,
      {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                  color: color ?? Colors.black)),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String? value,
      {Color? badgeColor, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
              flex: 3,
              child: Text(title,
                  style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(width: 12),
          Expanded(
            flex: 4,
            child: badgeColor != null
                ? Chip(
                    label: Text(value ?? '-',
                        style: TextStyle(
                            color: badgeColor,
                            fontWeight:
                                isBold ? FontWeight.bold : FontWeight.normal)),
                    backgroundColor: badgeColor.withOpacity(0.1),
                    side: BorderSide(color: badgeColor),
                  )
                : Text(value ?? '-',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            isBold ? FontWeight.bold : FontWeight.normal)),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
        width: 100,
        height: 100,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: 100,
          height: 100,
          color: Colors.grey[300],
          child: const Icon(Icons.broken_image, size: 40),
        ),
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
