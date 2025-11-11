import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../Constants/app_colors.dart';

class ReusableButton extends StatefulWidget {
  final String text;
  final VoidCallback? onTap; // simple tap
  final Future<void> Function()? onTapAsync; // async API call

  const ReusableButton({
    super.key,
    required this.text,
    this.onTap,
    this.onTapAsync,
  });

  @override
  State<ReusableButton> createState() => _ReusableButtonState();
}

class _ReusableButtonState extends State<ReusableButton> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:
          _isLoading
              ? null
              : () async {
                if (widget.onTap != null) {
                  widget.onTap!();
                } else if (widget.onTapAsync != null) {
                  setState(() {
                    _isLoading = true;
                  });
                  await widget.onTapAsync!();
                  setState(() {
                    _isLoading = false;
                  });
                }
              },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.darkprimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(0, 32),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        elevation: 1,
      ),
      child:
          _isLoading
              ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
              : Text(
                widget.text,
                style:  TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
    );
  }
}
