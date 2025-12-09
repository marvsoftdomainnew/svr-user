import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';

import '../utils/util.dart';
import '../viewmodels/warrenty_claim_controller.dart';

class ClaimBottomSheet extends StatefulWidget {
  final String productName;
  final String warrentyId;
  // final String productName;
  final String orderId;
  final String productId;
  final String purchaseDate;
  // final String warrentyId;
  const ClaimBottomSheet({
    super.key,
    required this.productName,
    required this.warrentyId,
    required this.orderId,
    required this.productId,
    required this.purchaseDate,
  });

  @override
  State<ClaimBottomSheet> createState() => _ClaimBottomSheetState();
}

class _ClaimBottomSheetState extends State<ClaimBottomSheet> {
  late TextEditingController addressController;
  TextEditingController commentController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // ✅ Added here

  @override
  void initState() {
    super.initState();
    addressController = TextEditingController();
  }

  @override
  void dispose() {
    addressController.dispose();
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, _) {
        bool isProfileLoaded = profileProvider.profile != null;

        if (isProfileLoaded && addressController.text.isEmpty) {
          addressController.text = profileProvider.profile!.address ?? '';
        }

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    Text(
                      "${widget.productName}",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 20),

                    isProfileLoaded
                        ? _buildModernField(
                          label: "Address",
                          controller: addressController,
                          icon: Icons.location_on_outlined,
                        )
                        : Shimmer(
                          duration: const Duration(seconds: 2),
                          color: Colors.grey[300]!,
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                    const SizedBox(height: 16),

                    _buildModernField(
                      label: "Note / Requirement",
                      controller: commentController,
                      icon: Icons.comment_outlined,
                    ),
                    const SizedBox(height: 24),

                    ElevatedButton.icon(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) {
                          return; // 🔥 stops here if any field fails
                        }
                        final comment = commentController.text.trim();
                        final claimProvider =
                            Provider.of<WarrentyClaimController>(
                              context,
                              listen: false,
                            );

                        // Show loader
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder:
                              (_) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                        );
                        final success = await claimProvider.claimWarrenty(
                          warrantyId: widget.warrentyId,
                          orderId: widget.orderId,
                          productId: widget.productId,
                          purchaseDate: widget.purchaseDate,
                          claimDate: DateTime.now().toString(),
                          issueDescription: comment,
                        );

                        Navigator.pop(context); // close loader

                        SnackbarUtil.showSuccess(claimProvider.responseMessage);

                        if (success)
                          Navigator.pop(context); // close bottom sheet
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        minimumSize: const Size(
                          double.infinity,
                          40,
                        ), // 👈 ye ab apply hoga
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 4,
                        tapTargetSize:
                            MaterialTapTargetSize
                                .shrinkWrap, // 👈 isse button shrink hoga
                      ),
                      icon: Icon(Icons.send, color: Colors.white, size: 18.sp),
                      label: Text(
                        "Submit Claim",
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget _buildModernField({
  required String label,
  required TextEditingController controller,
  required IconData icon,
  int maxLines = 1,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14.sp,
          color: AppColors.black,
        ),
      ),
      const SizedBox(height: 6),

      TextFormField(
        controller: controller,
        maxLines: maxLines,
        style: TextStyle(fontSize: 15.sp, color: AppColors.black),

        // ✅ VALIDATOR ADDED
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "$label is required";
          }
          return null;
        },

        decoration: InputDecoration(
          filled: true,
          isDense: true,
          hintText: label,
          hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.grey),

          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 4),
            child: Icon(icon, size: 18.sp, color: AppColors.primary),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),

          // NORMAL BORDER
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.iconGrey, width: 0.5),
          ),

          // FOCUSED BORDER
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 0.8),
          ),

          // ❌ ERROR BORDER
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.red, width: 0.8),
          ),

          // ❌ ERROR BORDER WHEN FOCUSED
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),

          // ❌ ERROR TEXT STYLE
          errorStyle: TextStyle(
            fontSize: 12.sp,
            color: Colors.red,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ],
  );
}
