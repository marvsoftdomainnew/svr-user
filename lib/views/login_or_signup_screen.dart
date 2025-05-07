// import 'package:flutter/material.dart';
// import 'package:svr/assets/app_colors.dart';
// import 'package:svr/views/otp_verification.dart';
//
//
// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _phoneController = TextEditingController();
//   bool isButtonEnabled = false;
//
//   void _onPhoneChanged(String value) {
//     setState(() {
//       isButtonEnabled = value.length == 10;
//     });
//   }
//
//   @override
//   void dispose() {
//     _phoneController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               'lib/assets/images/svrlogo.png',
//               height: 150,
//             ),
//             const SizedBox(height: 10),
//             const Text(
//               'India’s  fastest app',
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 4),
//             const Text(
//               'Log in or sign up',
//               style: TextStyle(color: Colors.grey),
//             ),
//             const SizedBox(height: 30),
//             Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   alignment: Alignment.center,
//                   height: 55,
//                   child: const Text('+91', style: TextStyle(fontSize: 16)),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: TextField(
//                     controller: _phoneController,
//                     keyboardType: TextInputType.number,
//                     maxLength: 10,
//                     onChanged: _onPhoneChanged,
//                     decoration: InputDecoration(
//                       counterText: '',
//                       hintText: 'Phone Number',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: isButtonEnabled ? () {Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => OtpVerification(
//                     phoneNumber: _phoneController.text,
//                   ),
//                 ),
//               );
//               } : null,
//               style: ButtonStyle(
//                 minimumSize: MaterialStateProperty.all(const Size.fromHeight(50)),
//                 backgroundColor: MaterialStateProperty.resolveWith<Color>(
//                       (states) {
//                     if (states.contains(MaterialState.disabled)) {
//                       return AppColors.lighterPrimary;
//                     }
//                     return AppColors.darkprimary;
//                   },
//                 ),
//                 foregroundColor: MaterialStateProperty.resolveWith<Color>(
//                       (states) {
//                     if (states.contains(MaterialState.disabled)) {
//                       return AppColors.lightPrimary;
//                     }
//                     return AppColors.white;
//                   },
//                 ),
//                 shape: MaterialStateProperty.all(
//                   RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//               child: const Text('Continue'),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../assets/app_colors.dart';
import '../utils/helpers/orientation_lock.dart';
import '../utils/helpers/sharedpreferences_service.dart';
import '../widgets/custom_button.dart';
import 'otp_verification.dart';

class LoginOrSignupScreen extends StatefulWidget {
  const LoginOrSignupScreen({super.key});

  @override
  State<LoginOrSignupScreen> createState() => _LoginOrSignupScreen();
}

class _LoginOrSignupScreen extends State<LoginOrSignupScreen> {
  late Future<SharedPreferencesService> _prefsFuture;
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
    _prefsFuture = SharedPreferencesService.getInstance();

    // Delay focus to avoid layout errors
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }


  @override
  void dispose() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColors.white,
      statusBarIconBrightness: Brightness.dark,
    ));
    _focusNode.dispose();
    _mobileController.dispose(); // Dispose of the controller
    super.dispose();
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const SizedBox(height: 20),
                    // const Text(
                    //   'Login OR Signup',
                    //   style: TextStyle(
                    //     fontSize: 22,
                    //     color: Colors.black,
                    //     fontWeight: FontWeight.w600,
                    //   ),
                    // ),
                    const SizedBox(height: 110),
                    const Text(
                      'Enter your Mobile Number',
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'We will send an SMS with a verification code on this number',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'Nunito',
                        color: AppColors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 30),

                    /// Mobile number field
                    TextField(
                      controller: _mobileController,
                      focusNode: _focusNode,
                      readOnly: true, // Prevents the keyboard from appearing
                      showCursor: true, // Displays the cursor
                      style: const TextStyle(
                        fontSize: 22,
                        color: AppColors.black,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: const InputDecoration(
                        hintText: '10-digit number',
                        hintStyle: TextStyle(
                          fontSize: 22,
                          color: AppColors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                        border: InputBorder.none, // Removes default border
                        focusedBorder: InputBorder.none, // Removes focus border as well

                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10.0,
                          horizontal: 0.0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 150),
                    // Verify Number button
                    CustomButton(
                      onPressed: isVerifyButtonEnabled
                          ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OtpVerification(
                                  phoneNumber: _mobileController.text,
                                ),
                          ),
                        );
                      }
                          : null,
                      // isEnabled: isVerifyButtonEnabled,
                      // solidColor: AppColors.primary,
                      // verticalPadding: 14.0,
                      text: 'Verify Number',
                    ),

                    const SizedBox(height: 5),
                  ],
                ),
              ),
              Column(
                children: [
                  /// Digits keypad
                  Column(
                    children: [
                      for (var i = 0; i < 3; i++)
                        Row(
                          children: List.generate(
                            3,
                                (index) =>
                                numButton((1 + 3 * i + index).toString()),
                          ),
                        ),
                      // 4th row with dot, 0, and backspace icon
                      Row(
                        children: [
                          numButton('.', isEnabled: false),
                          // Dot button disabled
                          numButton('0'),
                          // Zero button
                          Expanded(flex: 1, child: backspaceButton()),
                          // Backspace button
                        ],
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  /// This widget will be used for each digit
  Widget numButton(String text, {bool isEnabled = true}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(7.0),
        child: TextButton(
          onPressed: isEnabled
              ? () {
            setState(() {
              if (_mobileController.text.length < 10) {
                // Assuming max 10 digits for a phone number
                _mobileController.text += text;
                _updateVerifyButtonState();
              }
            });
          }
              : null, // Disable button if not enabled
          child: Text(
            text,
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.w400, color: AppColors.primary),
          ),
        ),
      ),
    );
  }

  Widget backspaceButton() {
    return IconButton(
      icon: const Icon(Icons.backspace_outlined),
      onPressed: () {
        setState(() {
          if (_mobileController.text.isNotEmpty) {
            _mobileController.text = _mobileController.text
                .substring(0, _mobileController.text.length - 1);
            _updateVerifyButtonState();
          }
        });
      },
    );
  }
  void _updateVerifyButtonState() {
    setState(() {
      isVerifyButtonEnabled = _mobileController.text.length == 10;
    });
  }
}
