import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/constants/app_colors.dart';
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
            Text(
              serviceItem.service.name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
            ),
            const SizedBox(height: 4),
            Text(
              serviceItem.comment,
              style: TextStyle(fontSize: 14.sp, color: AppColors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              "Price: ₹${serviceItem.service.rate}",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.confirmGreen,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
