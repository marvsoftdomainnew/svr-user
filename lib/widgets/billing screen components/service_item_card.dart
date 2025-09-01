import 'package:flutter/material.dart';
import 'package:svr/models/response/cart_item_list_response.dart';
import 'package:svr/views/services/service_detail.dart';

class ServiceItemCard extends StatelessWidget {
  final BillingServiceItem serviceItem;
  const ServiceItemCard({super.key, required this.serviceItem});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(serviceItem.service.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(serviceItem.comment),
            const SizedBox(height: 8),
            Text("Price: ₹${serviceItem.service.rate}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
