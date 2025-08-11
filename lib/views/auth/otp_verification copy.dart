import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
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
  final TextEditingController otpController = TextEditingController();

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
          title: const Text(
            'OTP verification',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                print("Nothing to pop!");
              }
            },
          ),
          // backgroundColor: Colors.white,
          // foregroundColor: Colors.black,
          // elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildOtpInputSection(),
                // _buildKeypadSection()
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOtpInputSection() {
    final defaultPinTheme = PinTheme(
      width: 40,
      height: 50,
      textStyle: TextStyle(
        fontSize: 20,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
    );
    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.primary),
      borderRadius: BorderRadius.circular(15),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // vertical center
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("lib/assets/images/otp.png", width: 250),
                SizedBox(height: 10),
                Text(
                  'We have sent a 6-digit code to your registered mobile number.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),
          Column(
            children: [
              Center(
                child: Pinput(
                  length: 6,
                  controller: otpController,
                  // cursorColor: AppColors.primary,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  // cursorColor: Colors.red,
                  submittedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      color: Colors.blue.shade50,
                    ),
                  ),
                  showCursor: true,
                  onChanged: (_) => _updateVerifyButtonState(),

                  onCompleted: (value) {},
                ),
              ),
              const SizedBox(height: 40),
              CustomButton(
                backgroundColor: AppColors.primary,
                borderRadius: 25,
                text: 'Verify OTP',
                onPressed: () async {
                  await preferencesService.setBool(AppKeys.isLoggedIn, true);
                  final prefs = await SharedPreferencesService.getInstance();

                  bool isProfileComplete =
                      prefs.getBool(AppKeys.isProfileComplete) ?? false;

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
                },
              ),
              const SizedBox(height: 150),
              Image.asset("lib/assets/images/svrlogo.png", width: 80),
            ],
          ),
        ],
      ),
    );
  }

  void _updateVerifyButtonState() {
    setState(() {
      isVerifyButtonEnabled = _otpController.text.length == 6;
    });
  }
}
