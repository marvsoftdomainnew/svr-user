// import 'package:flutter/material.dart';
// import 'package:svr/Constants/app_colors.dart';
// import 'package:svr/models/response/booked_services_response.dart';
// import 'package:svr/models/response/order_list_response.dart';

// enum OrderType { order, service }

// class OrderCard extends StatelessWidget {
//   final dynamic data;
//   final OrderType type;
//   final VoidCallback? onTap;
//   final VoidCallback? onCancel;

//   const OrderCard({
//     super.key,
//     required this.data,
//     required this.type,
//     this.onTap,
//     this.onCancel,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 8),
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey.shade300),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (type == OrderType.order)
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Image.network(
//                   'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
//                   width: 80,
//                   height: 80,
//                   fit: BoxFit.cover,
//                   errorBuilder:
//                       (_, __, ___) => Container(
//                         width: 80,
//                         height: 80,
//                         color: Colors.grey[300],
//                         child: const Icon(Icons.broken_image),
//                       ),
//                 ),
//               )
//             else
//               const Icon(
//                 Icons.cleaning_services,
//                 color: AppColors.primary,
//                 size: 50,
//               ),
//             const SizedBox(width: 12),
//             Expanded(
//               child:
//                   type == OrderType.order
//                       ? _buildOrderInfo(data as Order)
//                       : _buildServiceInfo(data as ServiceBooking),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildOrderInfo(Order order) {
//       final status = (order.status ?? '').toLowerCase();

//     Widget statusButton;

//     if (status == 'cancelled') {
//       statusButton = ElevatedButton(
//         onPressed: null, // ❌ not clickable
//         child: Text("Cancelled", style: TextStyle(color: Colors.grey)),
//         style: OutlinedButton.styleFrom(
//           side: const BorderSide(color: Colors.grey),
//           visualDensity: VisualDensity.compact,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         ),
//       );
//     } else if (status == 'completed') {
//       statusButton = OutlinedButton.icon(
//         onPressed: null, // ❌ not clickable
//         label: const Text("Completed", style: TextStyle(color: Colors.green)),
//         style: OutlinedButton.styleFrom(
//           side: const BorderSide(color: Colors.green),
//           visualDensity: VisualDensity.compact,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         ),
//       );
//     } else {
//       statusButton = OutlinedButton.icon(
//         onPressed: onCancel, // ✅ clickable
//         label: const Text("Cancel", style: TextStyle(color: Colors.red)),
//         style: OutlinedButton.styleFrom(
//           side: const BorderSide(color: Colors.red),
//           visualDensity: VisualDensity.compact,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         ),
//       );
//     }
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Order No: ${order.orderNo}',
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//         ),
//         const SizedBox(height: 4),
//         Text("Amount: ₹${order.amount}"),
//         Text("Pay Mode: ${order.payMode}"),
//         Text(
//           "Status: ${order.status ?? 'N/A'}",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: getStatusColor(order.status),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           order.createdAt.split("T").first,
//           style: const TextStyle(fontSize: 12, color: Colors.grey),
//         ),
//       ],
//     );
//   }

//   Widget _buildServiceInfo(ServiceBooking booking) {
//     final status = (booking.status ?? '').toLowerCase();

//     Widget statusButton;

//     if (status == 'cancelled') {
//       statusButton = ElevatedButton(
//         onPressed: null, // ❌ not clickable
//         child: Text("Cancelled", style: TextStyle(color: Colors.grey)),
//         style: OutlinedButton.styleFrom(
//           side: const BorderSide(color: Colors.grey),
//           visualDensity: VisualDensity.compact,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         ),
//       );
//     } else if (status == 'completed') {
//       statusButton = OutlinedButton.icon(
//         onPressed: null, // ❌ not clickable
//         label: const Text("Completed", style: TextStyle(color: Colors.green)),
//         style: OutlinedButton.styleFrom(
//           side: const BorderSide(color: Colors.green),
//           visualDensity: VisualDensity.compact,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         ),
//       );
//     } else {
//       statusButton = OutlinedButton.icon(
//         onPressed: onCancel, // ✅ clickable
//         label: const Text("Cancel", style: TextStyle(color: Colors.red)),
//         style: OutlinedButton.styleFrom(
//           side: const BorderSide(color: Colors.red),
//           visualDensity: VisualDensity.compact,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         ),
//       );
//     }

//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 booking.service.name,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text("Rate: ₹${booking.service.rate}"),
//               Text(
//                 "Status: ${booking.status ?? 'N/A'}",
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: getStatusColor(booking.status),
//                 ),
//               ),
//               Text(
//                 "Booked on: ${booking.createdAt.split("T").first}",
//                 style: const TextStyle(fontSize: 12, color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(width: 8),
//         statusButton,
//       ],
//     );
//   }

//   Color getStatusColor(String? status) {
//     switch (status?.toLowerCase()) {
//       case 'pending':
//         return Colors.orange;
//       case 'accepted':
//         return Colors.blue;
//       case 'completed':
//         return Colors.green;
//       case 'cancelled':
//         return Colors.red;
//       case 'processing':
//         return Colors.amber;
//       case 'verified':
//         return Colors.purple;
//       default:
//         return Colors.grey;
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:svr/Constants/app_colors.dart';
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
                  errorBuilder:
                      (_, __, ___) => Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image),
                      ),
                ),
              )
            else
              const Icon(
                Icons.cleaning_services,
                color: AppColors.primary,
                size: 50,
              ),
            const SizedBox(width: 12),
            Expanded(
              child:
                  type == OrderType.order
                      ? _buildOrderInfo(data as Order)
                      : _buildServiceInfo(data as ServiceBooking),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatusButton(String? status) {
    final lowerStatus = (status ?? '').toLowerCase();

    if (lowerStatus == 'cancelled') {
      return ElevatedButton(
        onPressed: null,
        child: const Text("Cancelled", style: TextStyle(color: Colors.grey)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.grey),
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      );
    } else if (lowerStatus == 'completed') {
      return OutlinedButton.icon(
        onPressed: null,
        label: const Text("Completed", style: TextStyle(color: Colors.green)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.green),
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      );
    } else {
      return OutlinedButton.icon(
        onPressed: onCancel,
        label: const Text("Cancel", style: TextStyle(color: Colors.red)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.red),
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      );
    }
  }

  Widget _buildOrderInfo(Order order) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order No: ${order.orderNo}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text("Amount: ₹${order.amount}"),
        Text("Pay Mode: ${order.payMode}"),
        Text(
          "Status: ${order.status ?? 'N/A'}",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: getStatusColor(order.status),
          ),
        ),
        // Bottom-right aligned button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              order.createdAt.split("T").first,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            buildStatusButton(order.status),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceInfo(ServiceBooking booking) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left: Service info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                booking.service.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text("Rate: ₹${booking.service.rate}"),
              Text(
                "Status: ${booking.status ?? 'N/A'}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: getStatusColor(booking.status),
                ),
              ),
              Text(
                "Booked on: ${booking.createdAt.split("T").first}",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Right: Status button
        buildStatusButton(booking.status),
      ],
    );
  }

  Color getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'accepted':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      case 'processing':
        return Colors.amber;
      case 'verified':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}
