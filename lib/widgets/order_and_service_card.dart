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
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = screenWidth * 0.04;
    final imageSize = screenWidth * 0.18;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        margin: EdgeInsets.symmetric(
          vertical: screenWidth * 0.02,
          horizontal: screenWidth * 0.01,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (type == OrderType.order)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                    width: imageSize,
                    height: imageSize,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, __, ___) => Container(
                          width: imageSize,
                          height: imageSize,
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.broken_image,
                            color: Colors.grey,
                          ),
                        ),
                  ),
                ),
              if (type == OrderType.order) SizedBox(width: screenWidth * 0.04),
              SizedBox(
                width:
                    type == OrderType.order
                        ? screenWidth * 0.6
                        : screenWidth * 0.8,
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

  Widget buildStatusChip(String? status, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final lowerStatus = (status ?? '').toLowerCase();
    Color bg = Colors.grey.shade200;
    Color fg = Colors.grey.shade700;

    switch (lowerStatus) {
      case 'pending':
        bg = Colors.orange.shade100;
        fg = Colors.orange.shade800;
        break;
      case 'accepted':
        bg = Colors.blue.shade100;
        fg = Colors.blue.shade800;
        break;
      case 'completed':
        bg = Colors.green.shade100;
        fg = Colors.green.shade800;
        break;
      case 'cancelled':
        bg = Colors.red.shade100;
        fg = Colors.red.shade800;
        break;
      case 'processing':
        bg = Colors.amber.shade100;
        fg = Colors.amber.shade800;
        break;
      case 'verified':
        bg = Colors.purple.shade100;
        fg = Colors.purple.shade800;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        (status ?? '').toUpperCase(),
        style: TextStyle(
          fontSize: screenWidth * 0.03,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }

  Widget _buildOrderInfo(Order order, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isPaid = order.isPaymentDone == 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                order.orderNo ,
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.w700,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            buildStatusChip(order.status, context),
          ],
        ),
        SizedBox(height: screenWidth * 0.015),
        Text(
          "Amount: ₹${order.amount}",
          style: TextStyle(fontSize: screenWidth * 0.04),
        ),
        SizedBox(height: screenWidth * 0.015),
        Text(
          isPaid ? "Payment Done" : "Payment Pending",
          style: TextStyle(
            fontSize: screenWidth * 0.035,
            fontWeight: FontWeight.bold,
            color: isPaid ? Colors.green.shade800 : Colors.red.shade800,
          ),
        ),
      ],
    );
  }

  Widget _buildServiceInfo(ServiceBooking booking, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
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
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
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
                  minimumSize: Size(screenWidth * 0.15, screenWidth * 0.08),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.02,
                    vertical: screenWidth * 0.01,
                  ),
                ),
                child: const Text("Cancel"),
              ),
          ],
        ),
        SizedBox(height: screenWidth * 0.015),
        Text(
          "Rate: ₹${booking.service.rate}",
          style: TextStyle(fontSize: screenWidth * 0.04),
        ),
        SizedBox(height: screenWidth * 0.015),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Booked on: ${booking.createdAt.split("T").first}",
              style: TextStyle(
                fontSize: screenWidth * 0.03,
                color: Colors.grey,
              ),
            ),
            Flexible(child: buildStatusChip(booking.status, context)),
          ],
        ),
      ],
    );
  }
}
