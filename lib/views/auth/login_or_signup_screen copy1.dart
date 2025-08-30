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
