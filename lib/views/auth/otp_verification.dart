import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/constants/app_colors.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/viewmodels/otp_verify_viewmodel.dart';
import 'package:svr/widgets/custom_button.dart';

class OtpVerification extends StatefulWidget {
  final String phoneNumber;
  final String otp;

  const OtpVerification({
    Key? key,
    required this.phoneNumber,
    required this.otp,
  }) : super(key: key);

  @override
  State<OtpVerification> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerification> {
  final TextEditingController otpController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool isVerifyButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
    _setSystemUIOverlayStyle();
  }

  void _setSystemUIOverlayStyle() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void dispose() {
    otpController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final otpVM = Provider.of<VerifyOtpViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "OTP Verification",
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset("lib/assets/images/otp.png", width: 250),
                const SizedBox(height: 16),
                Text(
                  "We have sent a 6-digit code to ${widget.phoneNumber}",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.darkGrey),
                ),
                const SizedBox(height: 8),
                Text(
                  "Your OTP is: ${widget.otp}",
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 30),
                Pinput(
                  length: 6,
                  controller: otpController,
                  focusNode: _focusNode,
                  defaultPinTheme: PinTheme(
                    width: 12.w,
                    height: 5.5.h,
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (_) => _updateVerifyButtonState(),
                ),
                const SizedBox(height: 40),
                CustomButton(
                  backgroundColor: AppColors.primary,
                  borderRadius: 25,
                  text: otpVM.isLoading ? "Verifying..." : "Verify OTP",
                  onPressed:
                      isVerifyButtonEnabled && !otpVM.isLoading
                          ? () async {
                            await otpVM.verifyOtp(
                              widget.phoneNumber,
                              otpController.text.trim(),
                            );

                            if (otpVM.errorMessage.isEmpty) {
                              bool isProfileComplete =
                                  otpVM
                                      .response
                                      ?.data
                                      ?.user
                                      .isProfileComplete ==
                                  1;
                              if (isProfileComplete) {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  AppRoutes.dashboard,
                                  (route) => false,
                                );
                              } else {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  AppRoutes.editprofile,
                                  arguments: {'isFromOtp': true},
                                  (route) => false,
                                );
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(otpVM.errorMessage)),
                              );
                            }
                          }
                          : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _updateVerifyButtonState() {
    setState(() {
      isVerifyButtonEnabled = otpController.text.length == 6;
    });
  }
}
