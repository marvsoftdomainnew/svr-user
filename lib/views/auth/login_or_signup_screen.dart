import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/login_or_signup_viewmodel.dart';
import 'package:svr/views/auth/otp_verification.dart';

class LoginOrSignupScreen extends StatefulWidget {
  const LoginOrSignupScreen({super.key});

  @override
  State<LoginOrSignupScreen> createState() => _LoginOrSignupScreenState();
}

class _LoginOrSignupScreenState extends State<LoginOrSignupScreen> {
  final TextEditingController _mobileController = TextEditingController();
  bool isVerifyButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  Future<void> _onVerify(BuildContext context) async {
    final viewModel = Provider.of<LoginOrSignupViewModel>(
      context,
      listen: false,
    );
    await viewModel.login(_mobileController.text.trim());

    if (viewModel.errorMessage.isEmpty) {
      final otp = viewModel.response?.data?.otp;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (_) => OtpVerification(
                phoneNumber: _mobileController.text.trim(),
                otp: otp!.toString(),
              ),
        ),
      );
    } else {
      _showResultDialog(isSuccess: true, message: viewModel.errorMessage);
    }
  }

  void _showResultDialog({required bool isSuccess, String? message}) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            // ✅ Conditional title
            title: Text(isSuccess ? 'Congratulations' : 'Error'),
            content: Text(
              message ??
                  (isSuccess ? 'Login successful!' : 'Something went wrong!'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LoginOrSignupViewModel>(context);

    // ✅ Screen size for responsiveness
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    // Scale factors
    final logoHeight = height * 0.18; // 18% of screen height
    final titleSize = width * 0.12; // scales with width
    final bodyFont = width * 0.04;
    final fieldFont = width * 0.045;
    final buttonFont = width * 0.05;
    final verticalPadding = height * 0.02;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.06,
            vertical: height * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ✅ App Logo
              Image.asset(
                "lib/assets/images/svrlogo.png",
                height: logoHeight,
                fit: BoxFit.contain,
              ),
              SizedBox(height: height * 0.03),

              // ✅ Welcome Title
              Text(
                "Welcome",
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: titleSize,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: height * 0.015),

              Text(
                "Enter your mobile number to receive a verification code",
                style: TextStyle(color: AppColors.black, fontSize: bodyFont),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: height * 0.06),

              // ✅ Input + Button
              Column(
                children: [
                  TextField(
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    onChanged:
                        (val) => setState(
                          () => isVerifyButtonEnabled = val.length == 10,
                        ),
                    style: TextStyle(fontSize: fieldFont),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.phone,
                        color: AppColors.primary,
                        size: width * 0.07,
                      ),
                      labelText: "Mobile Number",
                      labelStyle: TextStyle(fontSize: fieldFont * 0.9),
                      counterText: "",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppColors.primary,
                          width: 1.2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                          width: 1.2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.03),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:
                          isVerifyButtonEnabled
                              ? () => _onVerify(context)
                              : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          vertical: verticalPadding,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                      child:
                          viewModel.isLoading
                              ? SizedBox(
                                width: width * 0.05,
                                height: width * 0.05,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation(
                                    Colors.white,
                                  ),
                                ),
                              )
                              : Text(
                                "Send OTP",
                                style: TextStyle(
                                  fontSize: buttonFont,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.04),

              Text(
                "By continuing, you agree to our Terms & Conditions",
                style: TextStyle(
                  fontSize: width * 0.03,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
