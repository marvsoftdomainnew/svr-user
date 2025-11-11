import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../Constants/app_colors.dart';
import 'reuseable_button.dart';

class WarrantyCard extends StatelessWidget {
  final String productName;
  final double productPrice;
  final String? warrantyStartDate;
  final String? warrantyStartLabel;
  final String? lastServiceDate;
  final String? lastServiceLabel;
  final int? remainingServices;
  final String? remainingServicesLabel;
  final String buttonText;
  final VoidCallback? onClaim; // simple tap
  final Future<void> Function()? onClaimAsync; // API call
  final VoidCallback? onInfoTap;

  const WarrantyCard({
    super.key,
    required this.productName,
    required this.productPrice,
    this.warrantyStartDate,
    this.warrantyStartLabel,
    this.lastServiceDate,
    this.lastServiceLabel,
    this.remainingServices,
    this.remainingServicesLabel,
    required this.buttonText,
    this.onClaim,
    this.onClaimAsync,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool hasFreeServices = remainingServices != null && remainingServices! > 0;

    return Container(
      width: width * 0.94,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.primary.withOpacity(0.05),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding:  EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      productName,
                      style:  TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (!hasFreeServices)
                    InkWell(
                      onTap: onInfoTap,
                      child:  Icon(
                        Icons.info_outline,
                        color: AppColors.grey,
                        size: 19.sp,
                      ),
                    )
                  else
                    Text(
                      "₹${productPrice.toStringAsFixed(2)}",
                      style:  TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 5),
              if (warrantyStartDate != null)
                Row(
                  children: [
                     Icon(
                      Icons.calendar_today_rounded,
                      size: 14.sp,
                      color: AppColors.darkGrey,
                    ),
                    const SizedBox(width: 8),
                    Row(
                      children: [
                        Text(
                          "${warrantyStartLabel ?? "Warranty Start"}: ",
                          style:  TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.darkGrey,
                          ),
                        ),
                        Text(
                          "$warrantyStartDate",
                          style:  TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkGrey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              if (warrantyStartDate != null) const SizedBox(height: 5),

              if (lastServiceDate != null)
                Row(
                  children: [
                     Icon(
                      Icons.build_circle_outlined,
                      size: 14.sp,
                      color: AppColors.darkGrey,
                    ),
                    const SizedBox(width: 8),
                    Row(
                      children: [
                        Text(
                          "${lastServiceLabel ?? "Last Service"}: ",
                          style:  TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.darkGrey,
                          ),
                        ),
                        Text(
                          "$lastServiceDate",
                          style:  TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkGrey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              if (lastServiceDate != null && hasFreeServices)
                 SizedBox(height: 0.3.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (hasFreeServices)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.05),
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.3),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                           Icon(
                            Icons.card_giftcard,
                            size: 15.sp,
                            color: AppColors.darkGrey,
                          ),
                           SizedBox(width: 2.w),
                          Text(
                            "${remainingServicesLabel ?? "Free Services Left"}: $remainingServices",
                            style:  TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.darkGrey,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Text(
                      "₹${productPrice.toStringAsFixed(2)}",
                      style:  TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                  const Spacer(),
                  ReusableButton(
                    text: buttonText,
                    onTap: onClaim, // bottom sheet
                    onTapAsync: onClaimAsync, // API call
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
