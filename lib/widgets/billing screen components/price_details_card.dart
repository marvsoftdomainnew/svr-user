import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Constants/app_colors.dart';

class PriceDetailsCard extends StatelessWidget {
  final double originalTotal;
  final double totalDiscount;
  final double totalGST;
  final double totalAmount;
  final bool isServiceBooking;

  const PriceDetailsCard({
    super.key,
    required this.originalTotal,
    required this.totalDiscount,
    required this.totalGST,
    required this.totalAmount,
    required this.isServiceBooking,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text("Price Details", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
            const SizedBox(height: 8),
            if (!isServiceBooking) ...[
              _row("Price (items)", originalTotal),
              _row("Discount", -totalDiscount, color: Colors.green),
              _row("GST", totalGST, color: Colors.blue),
              const Divider(thickness: 1.2),
            ],
            _row("Total Amount", totalAmount, isBold: true, color: Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, double amount, {Color? color, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14.sp, color: AppColors.darkGrey),),
          Text(
            "₹${amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: color ?? Colors.black,
              fontSize: 15.sp
            ),
          ),
        ],
      ),
    );
  }
}
