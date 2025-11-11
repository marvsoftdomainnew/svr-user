import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';

class ClaimBottomSheet extends StatefulWidget {
  final String productName;
  const ClaimBottomSheet({super.key, required this.productName});

  @override
  State<ClaimBottomSheet> createState() => _ClaimBottomSheetState();
}

class _ClaimBottomSheetState extends State<ClaimBottomSheet> {
  late TextEditingController addressController;
  TextEditingController commentController = TextEditingController();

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
                    onPressed: () {
                      final address = addressController.text.trim();
                      final comment = commentController.text.trim();

                      if ([address, comment].any((e) => e.isEmpty)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Please fill all fields before submitting",
                            ),
                          ),
                        );
                        return;
                      }

                      print("Product: ${widget.productName}");
                      print("Address: $address");
                      print("Comment: $comment");

                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Claim submitted successfully!"),
                        ),
                      );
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
                    icon:  Icon(Icons.send, color: Colors.white, size: 18.sp),
                    label:  Text(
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
          fontSize: 14.sp, // 👈 limit font size
          color: AppColors.black,
        ),
      ),
      const SizedBox(height: 6),
      TextFormField(
        controller: controller,
        maxLines: maxLines,
        style: TextStyle(fontSize: 15.sp, color: AppColors.black),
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
          hintStyle: TextStyle(
            fontSize: 14.sp,
            color: AppColors.grey,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 4),
            child: Icon(icon, size: 18.sp, color: AppColors.primary),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.iconGrey, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 0.8),
          ),
        ),
      ),
    ],
  );
}
