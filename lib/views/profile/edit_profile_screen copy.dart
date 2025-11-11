// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';
// import 'package:sizer/sizer.dart';
// import 'package:svr/models/request/update_profile_request.dart';
// import 'package:svr/viewmodels/update_profile_controller.dart';
// import 'package:svr/widgets/custom_button.dart';
// import '../../Constants/app_colors.dart';
// import '../../Constants/app_keys.dart';
// import '../../roots/app_routes.dart';
// import '../../services/sharedpreferences_service.dart';

// class EditProfileScreen extends StatefulWidget {
//   @override
//   _EditProfileScreenState createState() => _EditProfileScreenState();
// }

// class _EditProfileScreenState extends State<EditProfileScreen> {
//   bool isFromOtp = false;

//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _cityController = TextEditingController();
//   final _buildingNameController = TextEditingController();
//   final _landmarkController = TextEditingController();
//   final _pincodeController = TextEditingController();
//   final _addressController = TextEditingController();

//   Future<void> _onSaveChanges() async {
//     if (_formKey.currentState?.validate() ?? false) {
//       final controller = Provider.of<UpdateProfileController>(
//         context,
//         listen: false,
//       );

//       final request = UpdateProfileRequest(
//         name: _nameController.text.trim(),
//         email: _emailController.text.trim(),
//         city: _cityController.text.trim(),
//         buildingName: _buildingNameController.text.trim(),
//         landmark: _landmarkController.text.trim(),
//         pincode: _pincodeController.text.trim(),
//         address: _addressController.text.trim(),
//         image: "", // If you want to pass base64 image later
//       );

//       final success = await controller.updateProfile(request);

//       if (success) {
//         final prefs = await SharedPreferencesService.getInstance();
//         await prefs.setBool(AppKeys.isProfileComplete, true);
//         print("✅ isProfileComplete = true SAVED in SharedPreferences");

//         Fluttertoast.showToast(
//           msg: "Profile updated successfully",
//           toastLength: Toast.LENGTH_SHORT,
//           gravity: ToastGravity.BOTTOM,
//           backgroundColor: AppColors.successGreen,
//           textColor: Colors.white,
//           fontSize: 16.0,
//         );

//         if (isFromOtp == true) {
//           try {
//             Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
//           } catch (e, stack) {
//             print("❌ Navigation error: $e");
//             print(stack);
//             _showErrorDialog("Navigation failed. Please try again.");
//           }
//         } else {
//           Navigator.pop(context, true);
//         }
//       } else {
//         _showErrorDialog(controller.errorMessage ?? "Something went wrong");
//       }
//     }
//   }

//   void _showErrorDialog(String error) {
//     showDialog(
//       context: context,
//       builder:
//           (_) => AlertDialog(
//             title: const Text("Error"),
//             content: Text(error),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text("OK"),
//               ),
//             ],
//           ),
//     );
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final args =
//         ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
//     if (args != null && args['isFromOtp'] == true) {
//       isFromOtp = true;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isLoading = context.watch<UpdateProfileController>().isLoading;

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         leading:
//             isFromOtp
//                 ? null
//                 : IconButton(
//                   icon: const Icon(Icons.arrow_back, color: AppColors.black),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//         centerTitle: true,
//         title: Text(
//           isFromOtp ? 'Complete Profile' : 'Edit Profile',
//           style:  TextStyle(color: AppColors.black, fontSize: 17.sp),
//         ),
//         elevation: 1,
//       ),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: SingleChildScrollView(
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     children: [
                     
//                       const SizedBox(height: 20),
//                       _buildTextField(
//                         'Name',
//                         _nameController,
//                         TextInputType.name,
//                       ),
//                       const SizedBox(height: 15),
//                       _buildTextField(
//                         'Email',
//                         _emailController,
//                         TextInputType.emailAddress,
//                       ),
//                       const SizedBox(height: 15),
//                       _buildTextField(
//                         'City',
//                         _cityController,
//                         TextInputType.text,
//                       ),
//                       const SizedBox(height: 15),
//                       _buildTextField(
//                         'Building Name',
//                         _buildingNameController,
//                         TextInputType.text,
//                       ),
//                       const SizedBox(height: 15),
//                       _buildTextField(
//                         'Landmark',
//                         _landmarkController,
//                         TextInputType.text,
//                       ),
//                       const SizedBox(height: 15),
//                       _buildTextField(
//                         'Pincode',
//                         _pincodeController,
//                         TextInputType.number,
//                       ),
//                       const SizedBox(height: 15),
//                       _buildTextField(
//                         'Address',
//                         _addressController,
//                         TextInputType.text,
//                         maxLines: 3,
//                       ),
//                       const SizedBox(height: 30),
//                       CustomButton(
//                         text: isFromOtp ? "Submit" : "Save Changes",
//                         onPressed: _onSaveChanges,
//                       ),

//                       const SizedBox(height: 30),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             if (isLoading) const Center(child: CircularProgressIndicator()),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(
//     String label,
//     TextEditingController controller,
//     TextInputType inputType, {
//     int maxLines = 1,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: inputType,
//       maxLines: maxLines,
      
//       inputFormatters:
//           label == "Pincode"
//               ? [
//                 LengthLimitingTextInputFormatter(6),
//                 FilteringTextInputFormatter.digitsOnly,
//               ]
//               : [],
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(color: AppColors.grey, fontSize: 14.sp),
//         isDense: true,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: AppColors.lightGrey),
//         ),
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 15,
//           vertical: 10,
//         ),
//       ),
//       validator: (value) {
//         if (value == null || value.isEmpty) {
//           return '$label cannot be empty';
//         }

//         if (label == "Pincode" &&
//             (value.length != 6 || int.tryParse(value) == null)) {
//           return 'Pincode must be 6 digits';
//         }

//         return null;
//       },
//     );
//   }
// }
 


//   // Center(
//                       //   child: GestureDetector(
//                       //     onTap: _pickImage,
//                       //     child: CircleAvatar(
//                       //       radius: 60,
//                       //       backgroundColor: Colors.grey.shade200,
//                       //       backgroundImage:
//                       //           _image != null
//                       //               ? FileImage(File(_image!.path))
//                       //               : null,
//                       //       child:
//                       //           _image == null
//                       //               ? Icon(
//                       //                 Icons.camera_alt,
//                       //                 size: 40,
//                       //                 color: Colors.grey.shade700,
//                       //               )
//                       //               : null,
//                       //     ),
//                       //   ),
//                       // ),


//   //                       XFile? _image;

//   // Future<void> _pickImage() async {
//   //   final ImagePicker picker = ImagePicker();
//   //   final XFile? pickedImage = await picker.pickImage(
//   //     source: ImageSource.gallery,
//   //   );
//   //   if (pickedImage != null) {
//   //     setState(() {
//   //       _image = pickedImage;
//   //     });
//   //   }
//   // }
