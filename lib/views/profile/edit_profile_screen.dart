import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/models/request/update_profile_request.dart';
import 'package:svr/viewmodels/update_profile_controller.dart';
import 'package:svr/widgets/custom_button.dart';
import '../../Constants/app_colors.dart';
import '../../Constants/app_keys.dart';
import '../../roots/app_routes.dart';
import '../../services/sharedpreferences_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  bool _isFromOtp = false;
  final _formKey = GlobalKey<FormState>();

  final _controllers = <String, TextEditingController>{};
  XFile? _image;

  @override
  void initState() {
    super.initState();
    for (final field in [
      'name',
      'email',
      'city',
      'buildingName',
      'landmark',
      'pincode',
      'address'
    ]) {
      _controllers[field] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args?['isFromOtp'] == true) {
      _isFromOtp = true;
    }
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _image = picked);
    }
  }

Future<void> _onSaveChanges() async {
  if (!(_formKey.currentState?.validate() ?? false)) return;

  final controller = context.read<UpdateProfileController>();
  final req = UpdateProfileRequest(
    name: _controllers['name']!.text.trim(),
    email: _controllers['email']!.text.trim(),
    city: _controllers['city']!.text.trim(),
    buildingName: _controllers['buildingName']!.text.trim(),
    landmark: _controllers['landmark']!.text.trim(),
    pincode: _controllers['pincode']!.text.trim(),
    address: _controllers['address']!.text.trim(),
    image: _image?.path ?? "",
  );

  final success = await controller.updateProfile(req);
  if (!mounted) return;

  success ? await _handleSuccess() : _showError(controller.errorMessage);
}

  Future<void> _handleSuccess() async {
    final prefs = await SharedPreferencesService.getInstance();
    await prefs.setBool(AppKeys.isProfileComplete, true);
    _showToast("Profile updated successfully", AppColors.successGreen);

    _isFromOtp
        ? Navigator.pushReplacementNamed(context, AppRoutes.dashboard)
        : Navigator.pop(context, true);
  }

  void _showToast(String message, Color color) {
    Fluttertoast.showToast(
      msg: message,
      gravity: ToastGravity.BOTTOM,
      toastLength: Toast.LENGTH_SHORT,
      backgroundColor: color,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  void _showError(String? msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Error"),
        content: Text(msg ?? "Something went wrong"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<UpdateProfileController>().isLoading;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          _buildFormBody(),
          if (isLoading) _buildLoadingOverlay(),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: _isFromOtp
          ? null
          : IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.black),
              onPressed: () => Navigator.pop(context),
            ),
      centerTitle: true,
      title: Text(
        _isFromOtp ? 'Complete Profile' : 'Edit Profile',
        style: TextStyle(
          color: AppColors.black,
          fontSize: 17.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: AppColors.lightGrey.withOpacity(0.3),
        ),
      ),
    );
  }

  Widget _buildFormBody() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderSection(),
              SizedBox(height: 3.h),
              _buildSectionTitle('Personal Information'),
              SizedBox(height: 2.h),
              _input('Full Name', 'name', Icons.person_outline, TextInputType.name),
              SizedBox(height: 2.h),
              _input('Email Address', 'email', Icons.email_outlined, TextInputType.emailAddress),

              SizedBox(height: 3.h),
              _buildSectionTitle('Address Details'),
              SizedBox(height: 2.h),
              _input('City', 'city', Icons.location_city_outlined, TextInputType.text),
              SizedBox(height: 2.h),
              _input('Building Name', 'buildingName', Icons.business_outlined, TextInputType.text),
              SizedBox(height: 2.h),
              _input('Landmark', 'landmark', Icons.place_outlined, TextInputType.text),
              SizedBox(height: 2.h),
              _input('Pincode', 'pincode', Icons.pin_drop_outlined, TextInputType.number, isPincode: true),
              SizedBox(height: 2.h),
              _input('Full Address', 'address', Icons.home_outlined, TextInputType.text, maxLines: 3),

              SizedBox(height: 4.h),
              CustomButton(
                text: _isFromOtp ? "Submit & Continue" : "Save Changes",
                onPressed: _onSaveChanges,
              ),
              SizedBox(height: 3.h),
            ],
          ),
        ),
      ),
    );
  }

  /// ✅ Profile Header with image picker
  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.grey.withOpacity(0.2),
                      AppColors.lightGrey.withOpacity(0.3),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  image: _image != null
                      ? DecorationImage(
                          image: FileImage(
                            File(_image!.path),
                          ),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _image == null
                    ? const Icon(
                        Icons.person_outline,
                        size: 50,
                        color: AppColors.grey,
                      )
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.black,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 16,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        Center(
          child: Text(
            _isFromOtp
                ? "Let's set up your profile"
                : "Update your information",
            style: TextStyle(
              color: AppColors.grey,
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

 Widget _input(
  String label,
  String key,
  IconData icon,
  TextInputType inputType, {
  int maxLines = 1,
  bool isPincode = false,
}) {
  return TextFormField(
    controller: _controllers[key],
    keyboardType: inputType,
    maxLines: maxLines,
    inputFormatters: isPincode
        ? [
            LengthLimitingTextInputFormatter(6),
            FilteringTextInputFormatter.digitsOnly,
          ]
        : [],
    style: TextStyle(fontSize: 14.sp, color: AppColors.black),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
      labelStyle: TextStyle(color: AppColors.grey, fontSize: 13.sp),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 4.w,
        vertical: maxLines > 1 ? 2.h : 1.5.h,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.never,
    ),
    validator: (v) {
      if (v == null || v.trim().isEmpty) return '$label is required';

      // ✅ Email validation
      if (key == 'email') {
        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
        if (!emailRegex.hasMatch(v.trim())) {
          return 'Enter a valid email address';
        }
      }

      // ✅ Pincode validation
      if (isPincode && (v.length != 6 || int.tryParse(v) == null)) {
        return 'Enter a valid 6-digit pincode';
      }

      return null;
    },
  );
} 


  Widget _buildSectionTitle(String title) => Text(
        title,
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
      );

  Widget _buildLoadingOverlay() => Container(
        color: Colors.black.withOpacity(0.3),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const CircularProgressIndicator(),
          ),
        ),
      );
}
