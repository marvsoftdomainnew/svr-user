// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:svr/roots/app_routes.dart';
//
// import '../assets/app_colors.dart';
//
// class OtpVerification extends StatefulWidget {
//   final String phoneNumber;
//
//   const OtpVerification({Key? key, required this.phoneNumber}) : super(key: key);
//
//   @override
//   State<OtpVerification> createState() => _OtpVerificationState();
// }
//
// class _OtpVerificationState extends State<OtpVerification> {
//   final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
//   final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
//
//   int _start = 30;
//   Timer? _timer;
//
//   @override
//   void initState() {
//     super.initState();
//     _startTimer();
//   }
//
//   void _startTimer() {
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_start == 0) {
//         setState(() {});
//         timer.cancel();
//       } else {
//         setState(() {
//           _start--;
//         });
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     for (var c in _controllers) {
//       c.dispose();
//     }
//     for (var n in _focusNodes) {
//       n.dispose();
//     }
//     super.dispose();
//   }
//
//   bool get isOTPComplete => _controllers.every((c) => c.text.isNotEmpty);
//
//   void _onDigitEntered(int index, String value) {
//     if (value.isNotEmpty && index < 3) {
//       _focusNodes[index + 1].requestFocus();
//     } else if (value.isEmpty && index > 0) {
//       _focusNodes[index - 1].requestFocus();
//     }
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('OTP verification'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     const SizedBox(height: 16),
//                     const Text("We've sent a verification code to", style: TextStyle(fontSize: 16)),
//                     const SizedBox(height: 4),
//                     Text(
//                       "+91 ${widget.phoneNumber}",
//                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                     ),
//                     const SizedBox(height: 32),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: List.generate(4, (index) {
//                         return SizedBox(
//                           width: 50,
//                           height: 55,
//                           child: TextField(
//                             controller: _controllers[index],
//                             focusNode: _focusNodes[index],
//                             keyboardType: TextInputType.number,
//                             maxLength: 1,
//                             textAlign: TextAlign.center,
//                             onChanged: (value) => _onDigitEntered(index, value),
//                             decoration: InputDecoration(
//                               counterText: '',
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                     const SizedBox(height: 24),
//                     Text(
//                       _start > 0 ? "Resend OTP IN $_start s" : "Resend OTP",
//                       style: TextStyle(
//                         color: _start > 0 ? Colors.grey : Colors.orange,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//               child: ElevatedButton(
//                 onPressed: isOTPComplete
//                     ? () {
//                   Navigator.pushNamedAndRemoveUntil(context, AppRoutes.dashboard, (route) => false,);
//                 }
//                     : null,
//                 style: ButtonStyle(
//                   minimumSize: MaterialStateProperty.all(const Size.fromHeight(50)),
//                   backgroundColor: MaterialStateProperty.resolveWith<Color>(
//                         (states) {
//                       if (states.contains(MaterialState.disabled)) {
//                         return AppColors.lighterPrimary;
//                       }
//                       return AppColors.darkprimary;
//                     },
//                   ),
//                   foregroundColor: MaterialStateProperty.resolveWith<Color>(
//                         (states) {
//                       if (states.contains(MaterialState.disabled)) {
//                         return AppColors.lightPrimary;
//                       }
//                       return AppColors.white;
//                     },
//                   ),
//                   shape: MaterialStateProperty.all(
//                     RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                 ),
//                 child: const Text('Continue'),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../../Constants/app_keys.dart';
import '../../roots/app_routes.dart';
import '../../services/sharedpreferences_service.dart';
import '../../utils/helpers/orientation_lock.dart';
import '../../widgets/custom_button.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({Key? key, required String phoneNumber})
    : super(key: key);

  @override
  State<OtpVerification> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerification> {
  final TextEditingController _otpController = TextEditingController();
  late SharedPreferencesService preferencesService;
  // final AppController _appController = Get.put(AppController());
  final FocusNode _focusNode = FocusNode();

  bool isVerifyButtonEnabled = false;
  late final bool isFromChangePassword;
  late final bool isFromAdharVerify;
  late final String? newPassword;
  late final String? token;
  late final String? clientId;
  late final int? aadharNumber;

  @override
  void initState() {
    super.initState();
    _initializePreferencesService();
    // _initializeArguments();
    _setSystemUIOverlayStyle();
    _focusNode.requestFocus();
  }
  Future<void> _initializePreferencesService() async {
    preferencesService = await SharedPreferencesService.getInstance();
  }
  // void _initializeArguments() {
  //   final args = Get.arguments as Map<String, dynamic>? ?? {};
  //   token = args['token'];
  //   isFromChangePassword = args['isFromChangePassword'] ?? false;
  //   newPassword = args['NewPassword'];
  //   isFromAdharVerify = args['isFromAdharVerify'] ?? false;
  //   clientId = args['client_id'];
  //   aadharNumber = args['aadhar_number'];
  // }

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
    _otpController.dispose();
    _focusNode.dispose();
    _setSystemUIOverlayStyle();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OrientationLock(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('OTP verification'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [_buildOtpInputSection(), _buildKeypadSection()],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpInputSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),
          const Text(
            'OTP verification',
            style: TextStyle(
              fontSize: 22,
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'We have sent a 6-digit code to your Email.\nIf you do not receive the email, please check your Spam folder.',
            style: TextStyle(
              fontSize: 14,
              fontFamily: 'Nunito',
              color: AppColors.grey,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 30),
          _buildOtpField(),
          const SizedBox(height: 120),
          CustomButton(
            // label: 'Verify OTP',
            // onPressed: isVerifyButtonEnabled ? _verifyOtp : null,
            // isEnabled: isVerifyButtonEnabled,
            backgroundColor: AppColors.primary,
            text: 'Verify OTP',
            onPressed: () async {
              await preferencesService.setBool(AppKeys.isLoggedIn, true);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.dashboard,
                (route) => false,
              );
            },
          ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  Widget _buildOtpField() {
    return TextField(
      controller: _otpController,
      focusNode: _focusNode,
      readOnly: true,
      showCursor: true,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 22,
        color: AppColors.black,
        fontWeight: FontWeight.w600,
      ),
      decoration: const InputDecoration(
        hintText: 'Enter 6-digit OTP',
        hintStyle: TextStyle(
          fontSize: 22,
          color: AppColors.grey,
          fontWeight: FontWeight.w600,
        ),
        border: InputBorder.none,
        focusedBorder: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(vertical: 10.0),
      ),
    );
  }

  Widget _buildKeypadSection() {
    return Column(
      children: [
        ...List.generate(3, (i) => _buildKeypadRow(1 + 3 * i)),
        _buildSpecialKeypadRow(),
      ],
    );
  }

  Widget _buildKeypadRow(int start) {
    return Row(
      children: List.generate(
        3,
        (index) => _buildNumButton((start + index).toString()),
      ),
    );
  }

  Widget _buildSpecialKeypadRow() {
    return Row(
      children: [
        const Spacer(),
        _buildNumButton('0'),
        Expanded(flex: 1, child: _buildBackspaceButton()),
      ],
    );
  }

  Widget _buildNumButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(7.0),
        child: TextButton(
          onPressed: () {
            if (_otpController.text.length < 6) {
              setState(() {
                _otpController.text += text;
                _updateVerifyButtonState();
              });
            }
          },
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceButton() {
    return IconButton(
      icon: const Icon(Icons.backspace_outlined),
      onPressed: () {
        if (_otpController.text.isNotEmpty) {
          setState(() {
            _otpController.text = _otpController.text.substring(
              0,
              _otpController.text.length - 1,
            );
            _updateVerifyButtonState();
          });
        }
      },
    );
  }

  void _updateVerifyButtonState() {
    setState(() {
      isVerifyButtonEnabled = _otpController.text.length == 6;
    });
  }

  // void _verifyOtp() {
  //   if (isFromChangePassword) {
  //     _verifyChangePasswordOtp();
  //   } else if (isFromAdharVerify) {
  //     _verifyAdharKyc();
  //   } else {
  //     _verifyEmailOtp();
  //   }
  // }

  // void _verifyChangePasswordOtp() {
  //   if (newPassword == null) {
  //     Util.debugPrint("New password is missing!");
  //     return;
  //   }
  //   final otp = int.tryParse(_otpController.text);
  //   final request = ChangepasswordRequest(newPassword: newPassword!, otp: otp!);
  //   _appController.verifyChangePasswordOtp(context, request);
  // }
  //
  // void _verifyAdharKyc() {
  //   final otp = int.tryParse(_otpController.text);
  //   final request = VerfyAadharRequest(
  //     aadharNo: aadharNumber!,
  //     otp: otp!,
  //     clientId: clientId!,
  //   );
  //   _appController.verifyAdhar(context, request);
  // }

  // void _verifyEmailOtp() {
  //   if (token == null) {
  //     Util.debugPrint("Token is missing!");
  //     return;
  //   }
  //   final request = VerifyEmailRequest(otp: _otpController.text);
  //   _appController.emailVerify(context, request, token!);
  // }
}
