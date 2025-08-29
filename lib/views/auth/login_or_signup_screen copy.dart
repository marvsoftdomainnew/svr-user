import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/login_or_signup_viewmodel.dart';
import 'package:svr/views/auth/otp_verification%20copy.dart';
// import 'package:svr/views/auth/otp_verification.dart';

class LoginOrSignupScreen extends StatefulWidget {
  const LoginOrSignupScreen({super.key});

  @override
  State<LoginOrSignupScreen> createState() => _LoginOrSignupScreenState();
}

class _LoginOrSignupScreenState extends State<LoginOrSignupScreen> {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  final FocusNode _focusNode = FocusNode();
  bool isVerifyButtonEnabled = false;
  bool isLoading = false;
  late VoidCallback onVerify = _onVerify;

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

  Future<void> _onVerify() async {
    final viewModel = Provider.of<LoginOrSignupViewModel>(
      context,
      listen: false,
    );

    try {
      await viewModel.login(_mobileController.text);

      if (viewModel.errorMessage.isEmpty) {
        // Navigator.pushAndRemoveUntil(
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) =>
                    OtpVerification(phoneNumber: _mobileController.text),
          ),
          // (Route<dynamic> route) => false, // ⬅️ This line is required
        );
      } else {
        final isSuccess = viewModel.errorMessage.toLowerCase().contains(
          'created',
        );
        _showErrorDialog(
          viewModel.errorMessage,
          title: isSuccess ? 'Congratulations' : 'Error',
        );
      }
    } catch (e) {
      _showErrorDialog("Unexpected error: ${e.toString()}");
    }
  }

  void _showErrorDialog(String? errorMessage, {String? title}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            title ?? 'Error',
          ),
          content: Text(
            errorMessage ?? "Something went wrong!",
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
                          flex: 1, // 2 parts space
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [instructiontext()],
                          ),
                        ),
                        Expanded(
                          flex: 2, // 3 parts space
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildPhoneNumberInput(),
                              SizedBox(height: 20),
                              Consumer<LoginOrSignupViewModel>(
                                builder: (context, viewModel, child) {
                                  return viewModel.isLoading
                                      ? const CircularProgressIndicator()
                                      : _buildSendOtpButton();
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Bottom content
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
        Text(
          'Enter your Mobile Number',
          style: TextStyle(
            fontSize: 26,
            fontFamily: 'Nunito',
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
          textAlign: TextAlign.end,
        ),
        SizedBox(height: 20),
        Text(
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
        counterStyle: TextStyle(color: AppColors.white),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your phone number';
        } else if (value.length != 10) {
          return 'Phone number must be 10 digits';
        }
        return null;
      },
      onChanged: (value) {
        setState(() {
          isVerifyButtonEnabled = value.length == 10;
        });
      },
    );
  }

  Widget _buildSendOtpButton() {
    return ElevatedButton(
      onPressed: isVerifyButtonEnabled && !isLoading ? onVerify : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        elevation: 6,
      ),
      child:
          isLoading
              ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 2.0,
                ),
              )
              : const Text(
                'Verify',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
    );
  }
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
