// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/models/response/services_response.dart';
// import 'package:svr/viewmodels/book_services_controller.dart';
// import 'package:svr/widgets/custom_button.dart';
// import '../../Constants/app_colors.dart';

// class ServiceDetail extends StatefulWidget {
//   final Service service;
//   const ServiceDetail({super.key, required this.service});

//   @override
//   State<ServiceDetail> createState() => _ServiceDetailState();
// }

// class _ServiceDetailState extends State<ServiceDetail> {
//   final TextEditingController _commentController = TextEditingController();
//   final int _maxWords = 100;
//   int _currentWordCount = 0;

//   int _wordCount(String text) {
//     return text
//         .trim()
//         .split(RegExp(r'\s+'))
//         .where((word) => word.isNotEmpty)
//         .length;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;

//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text(
//           "Service Details",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: AppColors.primary,
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Image Card
//               // Container(
//               //   height: height * 0.25,
//               //   width: double.infinity,
//               //   decoration: BoxDecoration(
//               //     borderRadius: BorderRadius.circular(16),
//               //     boxShadow: [
//               //       BoxShadow(
//               //         color: Colors.black12.withOpacity(0.05),
//               //         blurRadius: 8,
//               //         offset: const Offset(0, 4),
//               //       ),
//               //     ],
//               //     image: widget.service.imageUrl != null &&
//               //             widget.service.imageUrl!.isNotEmpty
//               //         ? DecorationImage(
//               //             image: NetworkImage(widget.service.imageUrl!),
//               //             fit: BoxFit.cover,
//               //           )
//               //         : const DecorationImage(
//               //             image: AssetImage(
//               //                 "lib/assets/images/placeholder_service.png"),
//               //             fit: BoxFit.cover,
//               //           ),
//               //   ),
//               // ),
//               // const SizedBox(height: 16),

//               // Service Name & Price Card
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12.withOpacity(0.03),
//                       blurRadius: 8,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.service.name,
//                       style: const TextStyle(
//                           fontSize: 22, fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       widget.service.description ?? "No description provided.",
//                       style: TextStyle(
//                         color: Colors.grey[700],
//                         fontSize: 14,
//                         height: 1.4,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     Text(
//                       "Price: ₹${widget.service.rate.replaceAll(RegExp(r'[^\d.]'), '')}",
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.green,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 24),

//               // Comment Section
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12.withOpacity(0.03),
//                       blurRadius: 8,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Add Comment",
//                       style:
//                           TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
//                     ),
//                     const SizedBox(height: 8),
//                     TextFormField(
//                       controller: _commentController,
//                       maxLines: 4,
//                       maxLength: _maxWords,
//                       decoration: InputDecoration(
//                         hintText: 'Write your comment here...',
//                         fillColor: Colors.grey[100],
//                         filled: true,
//                         contentPadding: const EdgeInsets.all(16),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide:
//                               BorderSide(color: Colors.grey.shade300, width: 1),
//                         ),
//                       ),
//                       onChanged: (text) {
//                         final words = _wordCount(text);
//                         setState(() => _currentWordCount = words);
//                         if (words > _maxWords) {
//                           Fluttertoast.showToast(
//                             msg: "Maximum $_maxWords words allowed.",
//                             backgroundColor: AppColors.alertRed,
//                           );
//                         }
//                       },
//                     ),
//                     const SizedBox(height: 8),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 100), 
//             ],
//           ),
//         ),
//       ),

//       // Sticky Bottom Button
//       bottomNavigationBar: SafeArea(
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           color: Colors.white,
//           child: CustomButton(
//             text: "Book Service",
//             onPressed: () {Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder:
//                                           (_) => BillingScreen(
//                                             cartItems: cartProvider.cartItems,
//                                           ),
//                                     ),
//                                   );
//             }
//             //  async {
//             //   final comment = _commentController.text.trim();
//             //   if (comment.isEmpty) {
//             //     Fluttertoast.showToast(
//             //       msg: "Please enter a comment before booking.",
//             //       backgroundColor: AppColors.alertRed,
//             //     );
//             //     return;
//             //   }

//             //   final bookingProvider = Provider.of<ServicesBookingProvider>(
//             //     context,
//             //     listen: false,
//             //   );

//             //   showDialog(
//             //     context: context,
//             //     barrierDismissible: false,
//             //     builder: (_) =>
//             //         const Center(child: CircularProgressIndicator()),
//             //   );

//             //   await bookingProvider.bookService(
//             //     serviceId: widget.service.id,
//             //     description: comment,
//             //   );

//             //   Navigator.pop(context); // Close loading dialog

//             //   if (bookingProvider.errorMessage.isNotEmpty) {
//             //     Fluttertoast.showToast(
//             //       msg: bookingProvider.errorMessage,
//             //       backgroundColor: AppColors.alertRed,
//             //     );
//             //   } else {
//             //     Fluttertoast.showToast(
//             //       msg: bookingProvider.bookingResponse?.message ??
//             //           'Service booked!',
//             //       backgroundColor: Colors.green,
//             //     );
//             //     Navigator.pop(context);
//             //   }
//             // },
//             borderRadius: 12,
//             height: 50,
//             width: double.infinity,
//           ),
//         ),
//       ),
//     );
//   }
// }
