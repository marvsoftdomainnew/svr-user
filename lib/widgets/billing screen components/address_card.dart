import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/Constants/app_colors.dart';

class AddressCard extends StatelessWidget {
  final String? address;
  const AddressCard({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.location_on, color: AppColors.alertRed),
        title:  Text("Deliver to", style:TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
        subtitle: Text(address ?? "Loading address...", style: TextStyle(color: AppColors.grey, fontSize: 13.sp),),
      ),
    );
  }
}
