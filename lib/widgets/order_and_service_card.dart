import 'package:flutter/material.dart';
import 'package:svr/models/response/booked_services_response.dart';
import 'package:svr/models/response/order_list_response.dart';

enum OrderType { order, service }

class OrderCard extends StatelessWidget {
  final dynamic data;
  final OrderType type;
  final VoidCallback? onTap;
  final VoidCallback? onCancel;

  const OrderCard({
    super.key,
    required this.data,
    required this.type,
    this.onTap,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (type == OrderType.order)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 72,
                      height: 72,
                      color: Colors.grey[200],
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
              if (type == OrderType.order) const SizedBox(width: 14),
              Expanded(
                child: type == OrderType.order
                    ? _buildOrderInfo(data as Order)
                    : _buildServiceInfo(data as ServiceBooking),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Status chip instead of plain button
  Widget buildStatusChip(String? status) {
    final lowerStatus = (status ?? '').toLowerCase();

    Color bg = Colors.grey.shade200;
    Color fg = Colors.grey.shade700;
    IconData icon = Icons.info_outline;

    switch (lowerStatus) {
      case 'pending':
        bg = Colors.orange.shade100;
        fg = Colors.orange.shade800;
        icon = Icons.hourglass_bottom;
        break;
      case 'accepted':
        bg = Colors.blue.shade100;
        fg = Colors.blue.shade800;
        icon = Icons.check_circle_outline;
        break;
      case 'completed':
        bg = Colors.green.shade100;
        fg = Colors.green.shade800;
        icon = Icons.done_all;
        break;
      case 'cancelled':
        bg = Colors.red.shade100;
        fg = Colors.red.shade800;
        icon = Icons.cancel_outlined;
        break;
      case 'processing':
        bg = Colors.amber.shade100;
        fg = Colors.amber.shade800;
        icon = Icons.sync;
        break;
      case 'verified':
        bg = Colors.purple.shade100;
        fg = Colors.purple.shade800;
        icon = Icons.verified;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 4),
          Text(
            (status ?? '').toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfo(Order order) {
  final statusLower = (order.status ?? '').toLowerCase();
  final canCancel = onCancel != null && statusLower != 'cancelled' && statusLower != 'shipped';

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              "Order #${order.orderNo}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (canCancel)
            OutlinedButton(
              onPressed: onCancel,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text("Cancel"),
            ),
        ],
      ),
      const SizedBox(height: 6),
      Text("Amount: ₹${order.amount}", style: const TextStyle(fontSize: 14)),
      Text("Pay Mode: ${order.payMode ?? 'N/A'}",
          style: const TextStyle(fontSize: 14, color: Colors.black87)),
      const SizedBox(height: 8),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            order.createdAt.split("T").first,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          buildStatusChip(order.status),
        ],
      ),
    ],
  );
}


 Widget _buildServiceInfo(ServiceBooking booking) {
  final statusLower = (booking.status ?? '').toLowerCase();
  final canCancel = onCancel != null && statusLower != 'cancelled' && statusLower != 'shipped';

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              booking.service.name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (canCancel)
            OutlinedButton(
              onPressed: onCancel,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text("Cancel"),
            ),
        ],
      ),
      const SizedBox(height: 6),
      Text("Rate: ₹${booking.service.rate}",
          style: const TextStyle(fontSize: 14)),
      const SizedBox(height: 6),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Booked on: ${booking.createdAt.split("T").first}",
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          buildStatusChip(booking.status),
        ],
      ),
    ],
  );
}


}
