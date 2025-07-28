import 'package:flutter/material.dart';
import '../../../../constants/app_colors.dart';
import '../../../../widgets/custom_button.dart';

class PhoneInputSection extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isVerifyButtonEnabled;
  final VoidCallback onVerify;
  final bool isLoading;

  const PhoneInputSection({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.isVerifyButtonEnabled,
    required this.onVerify,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 110),
            const Text(
              'Enter your Mobile Number',
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'We will send an SMS with a verification code on this number',
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'Nunito',
                color: AppColors.grey,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: controller,
              focusNode: focusNode,
              readOnly: true,
              showCursor: true,
              style: const TextStyle(
                fontSize: 22,
                color: AppColors.black,
                fontWeight: FontWeight.w600,
              ),
              decoration: const InputDecoration(
                hintText: '10-digit number',
                hintStyle: TextStyle(
                  fontSize: 22,
                  color: AppColors.grey,
                  fontWeight: FontWeight.w600,
                ),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10.0),
              ),
            ),
            const SizedBox(height: 150),
            CustomButton(
              text: 'Verify',
              onPressed: isVerifyButtonEnabled && !isLoading ? onVerify : null,
              child: isLoading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 2.0,
                ), 
              )
                  : null,
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}
