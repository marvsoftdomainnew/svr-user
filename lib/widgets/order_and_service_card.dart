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
    final screenWidth = MediaQuery.of(context).size.width; // ✅ responsive width

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
                    width: screenWidth * 0.18, // ✅ responsive image size
                    height: screenWidth * 0.18,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, __, ___) => Container(
                          width: screenWidth * 0.18,
                          height: screenWidth * 0.18,
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.broken_image,
                            color: Colors.grey,
                          ),
                        ),
                  ),
                ),
              if (type == OrderType.order) const SizedBox(width: 14),
              SizedBox(
                width:
                    type == OrderType.order
                        ? screenWidth * 0.64
                        : screenWidth * 0.85, // ✅ text area bhi responsive
                child:
                    type == OrderType.order
                        ? _buildOrderInfo(data as Order, context)
                        : _buildServiceInfo(data as ServiceBooking, context),
              ),
            ],
          ),
        ),
      ),
    );
  }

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

  Widget _buildOrderInfo(Order order, BuildContext context) {
    final statusLower = (order.status ?? '').toLowerCase();
    final canCancel =
        onCancel != null &&
        statusLower != 'cancelled' &&
        statusLower != 'shipped';

    final screenWidth = MediaQuery.of(context).size.width;
    final isPaid = order.isPaymentDone == 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                "${order.orderNo}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                overflow: TextOverflow.ellipsis, // ✅ prevent overflow
              ),
            ),
            buildStatusChip(order.status)
          ],
        ),
        const SizedBox(height: 6),
        Text("Amount: ₹${order.amount}", style: const TextStyle(fontSize: 14)),
// Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               order.createdAt.split("T").first,
//               style: const TextStyle(fontSize: 12, color: Colors.grey),
//             ),
//             // Flexible(child: buildStatusChip(order.status)),
//           ],
//         ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon(
            //   isPaid ? Icons.check_circle : Icons.error_outline,
            //   color: isPaid ? Colors.green.shade800 : Colors.red.shade800,
            //   size: 18,
            // ),
            // const SizedBox(width: 6),
            Text(
              isPaid ? "Payment Done" : "Payment Pending",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isPaid ? Colors.green.shade800 : Colors.red.shade800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        
      ],
    );
  }

  Widget _buildServiceInfo(ServiceBooking booking, BuildContext context) {
    final statusLower = (booking.status ?? '').toLowerCase();
    final canCancel =
        onCancel != null &&
        statusLower != 'cancelled' &&
        statusLower != 'shipped';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                booking.service.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (canCancel)
              OutlinedButton(
                onPressed: onCancel,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  minimumSize: const Size(60, 32),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                ),
                child: const Text("Cancel"),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          "Rate: ₹${booking.service.rate}",
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Booked on: ${booking.createdAt.split("T").first}",
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Flexible(child: buildStatusChip(booking.status)),
          ],
        ),
      ],
    );
  }
}
