import 'package:flutter/material.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/models/response/booked_services_response.dart';
import 'package:svr/models/response/order_list_response.dart';

enum OrderType { order, service }

class OrderCard extends StatelessWidget {
  final dynamic data;
  final OrderType type;
  final VoidCallback? onTap;

  const OrderCard({
    super.key,
    required this.data,
    required this.type,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (type == OrderType.order)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image),
                  ),
                ),
              )
            else
              const Icon(Icons.cleaning_services, color: AppColors.primary, size: 50),
            const SizedBox(width: 12),
            Expanded(
              child: type == OrderType.order
                  ? _buildOrderInfo(data as Order)
                  : _buildServiceInfo(data as ServiceBooking),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderInfo(Order order) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order No: ${order.orderNo}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        Text("Amount: ₹${order.amount}"),
        Text("Pay Mode: ${order.payMode}"),
        Text("Status: ${order.status}"),
        const SizedBox(height: 4),
        Text(order.createdAt.split("T").first,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildServiceInfo(ServiceBooking booking) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(booking.service.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        Text("Rate: ₹${booking.service.rate}"),
        Text("Status: ${booking.status}"),
        Text("Booked on: ${booking.createdAt.split("T").first}",
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}
