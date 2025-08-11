// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../Constants/app_colors.dart';
// import '../../Constants/app_keys.dart';
// import '../../roots/app_routes.dart';
// import '../../services/sharedpreferences_service.dart';
// import '../../utils/helpers/orientation_lock.dart';
// import '../../widgets/custom_button.dart';

// class OtpVerification extends StatefulWidget {
//   const OtpVerification({Key? key, required String phoneNumber})
//     : super(key: key);

//   @override
//   State<OtpVerification> createState() => _OtpVerificationScreenState();
// }

// class _OtpVerificationScreenState extends State<OtpVerification> {
//   final TextEditingController _otpController = TextEditingController();
//   late SharedPreferencesService preferencesService;

//   // final AppController _appController = Get.put(AppController());
//   final FocusNode _focusNode = FocusNode();

//   bool isVerifyButtonEnabled = false;
//   late final bool isFromChangePassword;
//   late final bool isFromAdharVerify;
//   late final String? newPassword;
//   late final String? token;
//   late final String? clientId;
//   late final int? aadharNumber;

//   @override
//   void initState() {
//     super.initState();
//     _initializePreferencesService();
//     // _initializeArguments();
//     _setSystemUIOverlayStyle();
//     _focusNode.requestFocus();
//   }

//   Future<void> _initializePreferencesService() async {
//     preferencesService = await SharedPreferencesService.getInstance();
//   }

//   // void _initializeArguments() {
//   //   final args = Get.arguments as Map<String, dynamic>? ?? {};
//   //   token = args['token'];
//   //   isFromChangePassword = args['isFromChangePassword'] ?? false;
//   //   newPassword = args['NewPassword'];
//   //   isFromAdharVerify = args['isFromAdharVerify'] ?? false;
//   //   clientId = args['client_id'];
//   //   aadharNumber = args['aadhar_number'];
//   // }

//   void _setSystemUIOverlayStyle() {
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarColor: AppColors.white,
//         statusBarIconBrightness: Brightness.dark,
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _otpController.dispose();
//     _focusNode.dispose();
//     _setSystemUIOverlayStyle();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return OrientationLock(
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text(
//             'OTP verification',
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
//           ),
//           centerTitle: true,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back),
//             onPressed: () {
//               if (Navigator.canPop(context)) {
//                 Navigator.pop(context);
//               } else {
//                 print("Nothing to pop!");
//               }
//             },
//           ),
//           // backgroundColor: Colors.white,
//           // foregroundColor: Colors.black,
//           // elevation: 0,
//         ),
//         body: SafeArea(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [_buildOtpInputSection(), _buildKeypadSection()],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildOtpInputSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const SizedBox(height: 40),
//           const Text(
//             'OTP verification',
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(height: 5),
//           const Text(
//             'We have sent a 6-digit code to your registered mobile number.\nIf you do not receive the email, please check your Spam folder.',
//             style: TextStyle(
//               fontSize: 14,
//               fontFamily: 'Nunito',
//               color: AppColors.grey,
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//           const SizedBox(height: 30),
//           _buildOtpField(),
//           const SizedBox(height: 120),
//           CustomButton(
//             // label: 'Verify OTP',
//             // onPressed: isVerifyButtonEnabled ? _verifyOtp : null,
//             // isEnabled: isVerifyButtonEnabled,
//             backgroundColor: AppColors.primary,
//             text: 'Verify OTP',
//             onPressed: () async {
//               await preferencesService.setBool(AppKeys.isLoggedIn, true);
//               final prefs = await SharedPreferencesService.getInstance();

//               bool isProfileComplete =
//                   prefs.getBool(AppKeys.isProfileComplete) ?? false;

//               if (isProfileComplete) {
//                 Navigator.pushNamedAndRemoveUntil(
//                   context,
//                   AppRoutes.dashboard,
//                   (route) => false,
//                 );
//               } else {
//                 Navigator.pushNamedAndRemoveUntil(
//                   context,
//                   AppRoutes.editprofile,

//                   arguments: {'isFromOtp': true},
//                   (route) => false,
//                 );
//               }
//             },
//           ),
//           const SizedBox(height: 5),
//         ],
//       ),
//     );
//   }

//   Widget _buildOtpField() {
//     return TextField(
//       controller: _otpController,
//       focusNode: _focusNode,
//       readOnly: true,
//       showCursor: true,
//       textAlign: TextAlign.center,
//       style: const TextStyle(
//         fontSize: 22,
//         color: AppColors.black,
//         fontWeight: FontWeight.w600,
//       ),
//       decoration: const InputDecoration(
//         hintText: 'Enter 6-digit OTP',
//         hintStyle: TextStyle(
//           fontSize: 22,
//           color: AppColors.grey,
//           fontWeight: FontWeight.w600,
//         ),
//         border: InputBorder.none,
//         focusedBorder: InputBorder.none,
//         contentPadding: EdgeInsets.symmetric(vertical: 10.0),
//       ),
//     );
//   }

//   Widget _buildKeypadSection() {
//     return Column(
//       children: [
//         ...List.generate(3, (i) => _buildKeypadRow(1 + 3 * i)),
//         _buildSpecialKeypadRow(),
//       ],
//     );
//   }

//   Widget _buildKeypadRow(int start) {
//     return Row(
//       children: List.generate(
//         3,
//         (index) => _buildNumButton((start + index).toString()),
//       ),
//     );
//   }

//   Widget _buildSpecialKeypadRow() {
//     return Row(
//       children: [
//         const Spacer(),
//         _buildNumButton('0'),
//         Expanded(flex: 1, child: _buildBackspaceButton()),
//       ],
//     );
//   }

//   Widget _buildNumButton(String text) {
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.all(7.0),
//         child: TextButton(
//           onPressed: () {
//             if (_otpController.text.length < 6) {
//               setState(() {
//                 _otpController.text += text;
//                 _updateVerifyButtonState();
//               });
//             }
//           },
//           child: Text(
//             text,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.w400,
//               color: AppColors.primary,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildBackspaceButton() {
//     return IconButton(
//       icon: const Icon(Icons.backspace_outlined),
//       onPressed: () {
//         if (_otpController.text.isNotEmpty) {
//           setState(() {
//             _otpController.text = _otpController.text.substring(
//               0,
//               _otpController.text.length - 1,
//             );
//             _updateVerifyButtonState();
//           });
//         }
//       },
//     );
//   }

//   void _updateVerifyButtonState() {
//     setState(() {
//       isVerifyButtonEnabled = _otpController.text.length == 6;
//     });
//   }
// }
