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
  final FocusNode _focusNode = FocusNode();
  bool isVerifyButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _mobileController.dispose();
    super.dispose();
  }

 Future<void> _onVerify(BuildContext context) async {
  final viewModel = Provider.of<LoginOrSignupViewModel>(
    context,
    listen: false,
  );

  // yaha sirf login call karna hai (void return hota hai)
  await viewModel.login(_mobileController.text.trim());

  if (viewModel.errorMessage.isEmpty) {
    // OTP yaha se nikal lo
    final otp = viewModel.response?.data?.otp;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerification(
          phoneNumber: _mobileController.text.trim(),
          otp: otp!.toString(), // ✅ OTP pass kar diya
        ),
      ),
    );
  } else {
    _showErrorDialog(viewModel.errorMessage);
  }
}


  void _showErrorDialog(String? errorMessage, {String? title}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title ?? 'Error'),
          content: Text(errorMessage ?? "Something went wrong!"),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LoginOrSignupViewModel>(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          _buildBackgroundImage(),
          _buildBlackOverlay(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 100,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [instructiontext()],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildPhoneNumberInput(),
                              const SizedBox(height: 20),
                              viewModel.isLoading
                                  ? const CircularProgressIndicator()
                                  : _buildSendOtpButton(context),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: _buildTermsAndConditions(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("lib/assets/images/On-Board img 2.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildBlackOverlay() {
    return Container(color: Colors.black.withOpacity(0.7));
  }

  Widget instructiontext() {
    return Column(
      children: [
        const Text(
          'Enter your Mobile Number',
          style: TextStyle(
            fontSize: 26,
            fontFamily: 'Nunito',
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
          textAlign: TextAlign.end,
        ),
        const SizedBox(height: 20),
        const Text(
          'We will send an SMS with a verification code on this number',
          style: TextStyle(
            fontSize: 16,
            fontFamily: 'Nunito',
            color: AppColors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneNumberInput() {
    return TextFormField(
      controller: _mobileController,
      keyboardType: TextInputType.phone,
      style: const TextStyle(color: Colors.black, fontSize: 18),
      maxLength: 10,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.phone, color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
        hintText: 'Enter your phone number',
        hintStyle: const TextStyle(color: Colors.black45),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        counterStyle: const TextStyle(color: AppColors.white),
      ),
      onChanged: (value) {
        setState(() {
          isVerifyButtonEnabled = value.length == 10;
        });
      },
    );
  }

  Widget _buildSendOtpButton(BuildContext context) {
    return ElevatedButton(
      onPressed: isVerifyButtonEnabled ? () => _onVerify(context) : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        elevation: 6,
      ),
      child: const Text(
        'Verify',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTermsAndConditions() {
    return Text(
      'By continuing, you agree to our Terms and Conditions',
      style: TextStyle(
        fontSize: 12,
        color: Colors.white.withOpacity(0.7),
        fontStyle: FontStyle.italic,
      ),
      textAlign: TextAlign.center,
    );
  }
}
