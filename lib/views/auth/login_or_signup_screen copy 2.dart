// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import '../../../constants/app_colors.dart';
// import '../../../utils/helpers/orientation_lock.dart';
// import '../../../viewmodels/login_or_signup_viewmodel.dart';
// import 'otp_verification.dart';
// import 'widgets/phone_input_section.dart';
// import 'widgets/phone_keypad.dart';

// class LoginOrSignupScreen extends StatefulWidget {
//   const LoginOrSignupScreen({super.key});

//   @override
//   State<LoginOrSignupScreen> createState() => _LoginOrSignupScreenState();
// }

// class _LoginOrSignupScreenState extends State<LoginOrSignupScreen> {
//   final TextEditingController _mobileController = TextEditingController();
//   final FocusNode _focusNode = FocusNode();
//   bool isVerifyButtonEnabled = false;

//   @override
//   void initState() {
//     super.initState();

//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarColor: AppColors.white,
//         statusBarIconBrightness: Brightness.dark,
//       ),
//     );

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) _focusNode.requestFocus();
//     });
//   }

//   @override
//   void dispose() {
//     _focusNode.dispose();
//     _mobileController.dispose();
//     super.dispose();
//   }

//   void _onKeyTap(String value) {
//     if (_mobileController.text.length < 10) {
//       _mobileController.text += value;
//       _updateVerifyButtonState();
//     }
//   }

//   void _onBackspace() {
//     if (_mobileController.text.isNotEmpty) {
//       _mobileController.text = _mobileController.text.substring(
//         0,
//         _mobileController.text.length - 1,
//       );
//       _updateVerifyButtonState();
//     }
//   }

//   void _updateVerifyButtonState() {
//     setState(() {
//       isVerifyButtonEnabled = _mobileController.text.length == 10;
//     });
//   }

//   Future<void> _onVerify() async {
//     final viewModel = Provider.of<LoginOrSignupViewModel>(
//       context,
//       listen: false,
//     );

//     try {
//       await viewModel.login(_mobileController.text);

//       if (viewModel.errorMessage.isEmpty) {
//         // Navigator.pushAndRemoveUntil(
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) =>
//                     OtpVerification(phoneNumber: _mobileController.text),
//           ),
//           // (Route<dynamic> route) => false, // ⬅️ This line is required
//         );
//       } else {
//         final isSuccess = viewModel.errorMessage.toLowerCase().contains(
//           'created',
//         );
//         _showErrorDialog(
//           viewModel.errorMessage,
//           title: isSuccess ? 'Congratulations' : 'Error',
//         );
//       }
//     } catch (e) {
//       _showErrorDialog("Unexpected error: ${e.toString()}");
//     }
//   }

//   void _showErrorDialog(String? errorMessage, {String? title}) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text(
//             title ?? 'Error',
//             // style: const TextStyle(color: AppColors.black),
//           ),
//           content: Text(
//             errorMessage ?? "Something went wrong!",
//             // style: const TextStyle(color: AppColors.black),
//           ),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return OrientationLock(
//       child: Scaffold(
//         // backgroundColor: AppColors.white,
//         body: SafeArea(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               PhoneInputSection(
//                 controller: _mobileController,
//                 focusNode: _focusNode,
//                 isVerifyButtonEnabled: isVerifyButtonEnabled,
//                 onVerify: _onVerify,
//                 isLoading: context.watch<LoginOrSignupViewModel>().isLoading,
//               ),
//               PhoneKeypad(onKeyTap: _onKeyTap, onBackspace: _onBackspace),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/login_or_signup_viewmodel.dart';
import 'package:svr/views/auth/otp_verification%20copy.dart';
import 'package:svr/views/auth/otp_verification.dart';
import 'package:svr/widgets/custom_button.dart';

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
  late bool isLoading;
  late VoidCallback onVerify;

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

  // void _onKeyTap(String value) {
  //   if (_mobileController.text.length < 10) {
  //     _mobileController.text += value;
  //     _updateVerifyButtonState();
  //   }
  // }

  // void _onBackspace() {
  //   if (_mobileController.text.isNotEmpty) {
  //     _mobileController.text = _mobileController.text.substring(
  //       0,
  //       _mobileController.text.length - 1,
  //     );
  //     _updateVerifyButtonState();
  //   }
  // }

  // void _updateVerifyButtonState() {
  //   setState(() {
  //     isVerifyButtonEnabled = _mobileController.text.length == 10;
  //   });
  // }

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
            // style: const TextStyle(color: AppColors.black),
          ),
          content: Text(
            errorMessage ?? "Something went wrong!",
            // style: const TextStyle(color: AppColors.black),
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
          AnimatedPadding(
            duration: const Duration(milliseconds: 300),
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Center(
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 100),
                      _buildWelcomeText(),
                      const SizedBox(height: 10),
                      _buildInstructionText(),
                      const SizedBox(height: 60),
                      _buildPhoneNumberInput(),
                      const SizedBox(height: 20),
                      Consumer<LoginOrSignupViewModel>(
                        builder: (context, viewModel, child) {
                          return viewModel.isLoading
                              ? CircularProgressIndicator()
                              : _buildSendOtpButton();
                        },
                      ),
                      const SizedBox(height: 20),
                      Column(
                        children: [
                          Stack(
                            children: [
                              Container(height: 200),
                              Positioned(
                                bottom: 20,
                                child: _buildTermsAndConditions(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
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

  Widget _buildWelcomeText() {
    return const Text(
      'Enter your Mobile Number',
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildInstructionText() {
    return const Text(
      'We will send an SMS with a verification code on this number',
      style: TextStyle(
        fontSize: 14,
        fontFamily: 'Nunito',
        color: AppColors.white,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildPhoneNumberInput() {
    return TextField(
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
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
      ),
    );
  }

  Widget _buildSendOtpButton() {
    return CustomButton(
      text: 'Verify',
      onPressed: isVerifyButtonEnabled && !isLoading ? onVerify : null,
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
              : null,
    );

    // ElevatedButton(
    //   width: double.infinity,
    //   onPressed: _onVerify, // <-- directly calls the method
    //   style: ElevatedButton.styleFrom(
    //     backgroundColor: Colors.orangeAccent,
    //     padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
    //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    //     elevation: 6,
    //   ),
    //   child: const Text(
    //     'Verify',
    //     style: TextStyle(
    //       color: Colors.white,
    //       fontSize: 18,
    //       fontWeight: FontWeight.bold,
    //     ),
    //   ),
    // );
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

// }
