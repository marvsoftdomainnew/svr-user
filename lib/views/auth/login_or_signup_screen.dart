import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../constants/app_colors.dart';
import '../../../utils/helpers/orientation_lock.dart';
import '../../../widgets/custom_button.dart';
import '../../viewmodels/login_or_signup_viewmodel.dart';
import 'otp_verification.dart';
import 'widgets/phone_input_section.dart';
import 'widgets/phone_keypad.dart';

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

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColors.white,
      statusBarIconBrightness: Brightness.dark,
    ));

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

  void _onKeyTap(String value) {
    if (_mobileController.text.length < 10) {
      _mobileController.text += value;
      _updateVerifyButtonState();
    }
  }

  void _onBackspace() {
    if (_mobileController.text.isNotEmpty) {
      _mobileController.text =
          _mobileController.text.substring(0, _mobileController.text.length - 1);
      _updateVerifyButtonState();
    }
  }

  void _updateVerifyButtonState() {
    setState(() {
      isVerifyButtonEnabled = _mobileController.text.length == 10;
    });
  }

  // Hit API and handle the response
  Future<void> _onVerify() async {
    final viewModel = Provider.of<LoginOrSignupViewModel>(context, listen: false);

    try {
      // Call the login method
      await viewModel.login(_mobileController.text);

      // Check for success response after login
      if (viewModel.errorMessage == null || viewModel.errorMessage!.isEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OtpVerification(
              phoneNumber: _mobileController.text,
            ),
          ),
        );
      } else {
        print("Error Message: ${viewModel.errorMessage}");
        // Handle error message here
        _showErrorDialog(viewModel.errorMessage);
      }
    } catch (e) {
      // Handle any unexpected error
      _showErrorDialog("Unexpected error: ${e.toString()}");
    }
  }

  // Show error dialog if login fails
  void _showErrorDialog(String? errorMessage) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(errorMessage ?? "Something went wrong!",style: TextStyle(color: AppColors.black),),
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
    return OrientationLock(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PhoneInputSection(
                controller: _mobileController,
                focusNode: _focusNode,
                isVerifyButtonEnabled: isVerifyButtonEnabled,
                onVerify: _onVerify,
                isLoading: context.watch<LoginOrSignupViewModel>().isLoading,
              ),
              PhoneKeypad(
                onKeyTap: _onKeyTap,
                onBackspace: _onBackspace,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

