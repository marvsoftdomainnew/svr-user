// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/Constants/api_constants.dart';
// import 'package:svr/Constants/app_colors.dart';
// import 'package:svr/models/response/product_response.dart';
// import 'package:svr/roots/app_routes.dart';
// import 'package:svr/viewmodels/add_to_cart_provider.dart';
// import 'package:svr/viewmodels/booked_service_list_provider.dart';
// import 'package:svr/viewmodels/cancel_service_controller.dart';
// import 'package:svr/viewmodels/cart_item_list_controller.dart';
// import 'package:svr/viewmodels/order_list_provider.dart';
// import 'package:svr/viewmodels/product_controller.dart';
// import 'package:svr/viewmodels/services_controller.dart';
// import 'package:svr/views/dashboard/product_details_screen.dart';
// import 'package:svr/views/services/service_detail.dart';
// import 'package:svr/widgets/order_and_service_card.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Provider.of<ProductProvider>(context, listen: false).fetchProducts();
//     Provider.of<CartItemController>(context, listen: false).fetchCartItems();
//     Provider.of<ServicesProvider>(context, listen: false).fetchServices();
//     Provider.of<BookedServiceListProvider>(
//       context,
//       listen: false,
//     ).fetchBookedServices();
//   }

//   void _showCancelConfirmation(
//     BuildContext context,
//     String id, {
//     required bool isOrder,
//   }) {
//     final serviceController = Provider.of<CancelServiceController>(
//       context,
//       listen: false,
//     );

//     final reasonController = TextEditingController();
//     final formKey = GlobalKey<FormState>();
//     final int _maxWords = 100;
//     int _currentWordCount = 0;

//     int _wordCount(String text) {
//       return text
//           .trim()
//           .split(RegExp(r'\s+'))
//           .where((word) => word.isNotEmpty)
//           .length;
//     }

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return SafeArea(
//           child: Padding(
//             padding: MediaQuery.of(context).viewInsets,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Form(
//                 key: formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Cancel Reason',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     const SizedBox(height: 12),

//                     TextFormField(
//                       controller: reasonController, // 🔧 ADD THIS
//                       maxLines: 4,
//                       maxLength: 50,
//                       decoration: InputDecoration(
//                         hintText: 'Write your comment here...',
//                         fillColor: Colors.white,
//                         filled: true,
//                         contentPadding: const EdgeInsets.all(16),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide(color: Colors.grey.shade300),
//                         ),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.trim().isEmpty) {
//                           return 'Please enter a cancellation reason.';
//                         }
//                         return null;
//                       },
//                       onChanged: (text) {
//                         final words = _wordCount(text);
//                         setState(() => _currentWordCount = words);
//                         if (words > _maxWords) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text(
//                                 "Maximum 50 characters allowed.",
//                               ), // also correct typo: "chartors"
//                               backgroundColor: Colors.red,
//                             ),
//                           );
//                         }
//                       },
//                     ),
//                     const SizedBox(height: 20),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Padding(
//                             padding: const EdgeInsets.only(right: 8.0),
//                             child: OutlinedButton(
//                               onPressed: () => Navigator.pop(context),
//                               child: const Text("Close"),
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: Padding(
//                             padding: const EdgeInsets.only(left: 8.0),
//                             child: ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.red,
//                               ),
//                               onPressed: () async {
//                                 if (!formKey.currentState!.validate()) return;
//                                 final reason = reasonController.text.trim();
//                                 bool success = false;

//                                 success = await serviceController.cancelService(
//                                   bookingId: id,
//                                   reason: reason,
//                                 );

//                                 final msg = serviceController.message;
//                                 if (success) {
//                                   if (isOrder) {
//                                     Provider.of<OrderListProvider>(
//                                       context,
//                                       listen: false,
//                                     ).fetchOrders();
//                                   } else {
//                                     Provider.of<BookedServiceListProvider>(
//                                       context,
//                                       listen: false,
//                                     ).fetchBookedServices();
//                                   }

//                                   Navigator.pop(context);
//                                   ScaffoldMessenger.of(
//                                     context,
//                                   ).showSnackBar(SnackBar(content: Text(msg)));
//                                 } else {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(
//                                       content: Text("Failed to cancel: $msg"),
//                                     ),
//                                   );
//                                 }
//                               },
//                               child: const Text(
//                                 "Confirm Cancel",
//                                 style: TextStyle(
//                                   color: AppColors.white,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final width = size.width;
//     final height = size.height;

//     return Scaffold(
//       backgroundColor: Colors.grey.shade50,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         elevation: 2,
//         automaticallyImplyLeading: false,
//         title: Text(
//           "SVR",
//           style: TextStyle(
//             fontSize: width * 0.065, // responsive font
//             fontWeight: FontWeight.w800,
//             color: Colors.white,
//           ),
//         ),
//         actions: [
//           Padding(
//             padding: EdgeInsets.only(right: width * 0.03),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 OutlinedButton.icon(
//                   onPressed: () {
//                     Navigator.pushNamed(
//                       context,
//                       AppRoutes.bookService,
//                       arguments: {'fromAddedButton': true},
//                     );
//                   },
//                   icon: Icon(
//                     Icons.design_services,
//                     color: Colors.white,
//                     size: width * 0.05,
//                   ),
//                   label: Text(
//                     "Book Services",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w500,
//                       fontSize: width * 0.035,
//                     ),
//                   ),
//                   style: OutlinedButton.styleFrom(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: width * 0.03,
//                       vertical: height * 0.007,
//                     ),
//                     textStyle: TextStyle(fontSize: width * 0.03),
//                   ),
//                 ),
//                 SizedBox(width: width * 0.03),
//                 InkWell(
//                   onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
//                   borderRadius: BorderRadius.circular(100),
//                   child: CircleAvatar(
//                     radius: width * 0.05,
//                     backgroundColor: AppColors.lighterPrimary,
//                     child: Icon(
//                       Icons.person,
//                       color: Colors.black,
//                       size: width * 0.06,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),

//       body: SafeArea(
//         child: Consumer<ProductProvider>(
//           builder: (context, provider, _) {
//             if (provider.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (provider.errorMessage.isNotEmpty) {
//               return Center(
//                 child: Text(
//                   provider.errorMessage,
//                   style: TextStyle(color: Colors.red, fontSize: width * 0.04),
//                 ),
//               );
//             } else if (provider.productList.isEmpty) {
//               return Center(
//                 child: Text(
//                   'No products available.',
//                   style: TextStyle(fontSize: width * 0.04),
//                 ),
//               );
//             }

//             return RefreshIndicator(
//               onRefresh: () async {
//                 await provider.fetchProducts();
//               },
//               child: SingleChildScrollView(
//                 physics: const AlwaysScrollableScrollPhysics(),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     bannerHeader(width, height),
//                     sectionTitle("Quick Services", width),
//                     SizedBox(
//                       height: 120,
//                       child: Consumer<ServicesProvider>(
//                         builder: (context, serviceProvider, _) {
//                           if (serviceProvider.isLoading) {
//                             return const Center(
//                               child: CircularProgressIndicator(),
//                             );
//                           } else if (serviceProvider.errorMessage.isNotEmpty) {
//                             return Center(
//                               child: Text(serviceProvider.errorMessage),
//                             );
//                           } else if (serviceProvider.servicesList.isEmpty) {
//                             return const Center(
//                               child: Text("No services available."),
//                             );
//                           }

//                           return ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             padding: const EdgeInsets.symmetric(horizontal: 16),
//                             itemCount: serviceProvider.servicesList.length,
//                             itemBuilder: (context, index) {
//                               final service =
//                                   serviceProvider.servicesList[index];
//                               return serviceCard(
//                                 title: service.name,
//                                 rate: service.rate,
//                                 description: service.description!,
//                                 width: width,
//                                 height: height,
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder:
//                                           (_) =>
//                                               ServiceDetail(service: service),
//                                     ),
//                                   );
//                                 },
//                                 // service.description,
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                     sectionTitle("Best-Selling Water Purifiers", width),
//                     horizontalProductList(provider.productList, width, height),
//                     sectionTitle("Your Booked Services", width),
//                     Consumer<BookedServiceListProvider>(
//                       builder: (context, bookedProvider, _) {
//                         if (bookedProvider.isLoading) {
//                           return const Center(
//                             child: CircularProgressIndicator(),
//                           );
//                         } else if (bookedProvider.services.isEmpty) {
//                           return Center(
//                             child: Padding(
//                               padding: const EdgeInsets.all(16.0),
//                               child: Text(
//                                 bookedProvider.message.isNotEmpty
//                                     ? bookedProvider.message
//                                     : 'No services booked',
//                                 style: TextStyle(
//                                   fontSize: width * 0.04,
//                                   color: Colors.grey.shade700,
//                                 ),
//                               ),
//                             ),
//                           );
//                         }

//                         return ListView.builder(
//                           physics:
//                               const NeverScrollableScrollPhysics(), // 👈 scroll issue fix
//                           shrinkWrap:
//                               true, // 👈 required when inside SingleChildScrollView
//                           padding: const EdgeInsets.all(12),
//                           itemCount: bookedProvider.services.length,
//                           itemBuilder: (context, index) {
//                             final booking = bookedProvider.services[index];
//                             return OrderCard(
//                               data: booking,
//                               type: OrderType.service,
//                               onCancel: () {
//                                 _showCancelConfirmation(
//                                   context,
//                                   booking.id,
//                                   isOrder: false,
//                                 );
//                               },
//                               onTap: () {
//                               },
//                             );
//                           },
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   /// Section Title
//   Widget sectionTitle(String text, double width) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         horizontal: width * 0.04,
//         vertical: width * 0.03,
//       ),
//       child: Text(
//         text,
//         style: TextStyle(fontSize: width * 0.05, fontWeight: FontWeight.w700),
//       ),
//     );
//   }

//   /// Modern Banner
//   Widget bannerHeader(double width, double height) {
//     return Container(
//       margin: EdgeInsets.all(width * 0.03),
//       height: height * 0.25,
//       clipBehavior: Clip.hardEdge,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(width * 0.05),
//       ),
//       child: Stack(
//         children: [
//           Image.network(
//             'https://media.licdn.com/dms/image/v2/C511BAQHrD9w5-duPUw/company-background_10000/company-background_10000/0/1584495789993/ropoint_cover?e=2147483647&v=beta&t=yfr2zPpjTSl5r4P6Le93dA6b93Yukaempyj5n2I4jLM',
//             height: height * 0.25,
//             width: double.infinity,
//             fit: BoxFit.cover,
//           ),
//           Container(
//             height: height * 0.25,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.black.withOpacity(0.6),
//                   Colors.transparent,
//                   Colors.black.withOpacity(0.5),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//           ),
//           Positioned.fill(
//             child: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "IF YOU NEED ANY RO WATER PURIFIER SOLUTION,\nWE ARE AVAILABLE FOR YOU",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: width * 0.035,
//                       fontWeight: FontWeight.w600,
//                       height: 1.4,
//                     ),
//                   ),
//                   SizedBox(height: height * 0.01),
//                   Text(
//                     "09999988877",
//                     style: TextStyle(
//                       color: Colors.orangeAccent,
//                       fontSize: width * 0.045,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Horizontal Product List
//   Widget horizontalProductList(
//     List<Product> products,
//     double width,
//     double height,
//   ) {
//     return SizedBox(
//       height: height * 0.33, // responsive
//       child: ListView.separated(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.04),
//         scrollDirection: Axis.horizontal,
//         itemCount: products.length,
//         separatorBuilder: (_, __) => SizedBox(width: width * 0.01),
//         itemBuilder:
//             (context, index) => productItem(products[index], width, height),
//       ),
//     );
//   }

//   /// Product Card
//   Widget productItem(Product product, double width, double height) {
//     final cartProvider = Provider.of<CartItemController>(context);
//     final isInCart = cartProvider.cartItems.any(
//       (item) => item.productId == product.id,
//     );

//     return InkWell(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => ProductDetailScreen(product: product),
//           ),
//         );
//       },
//       borderRadius: BorderRadius.circular(width * 0.04),
//       child: Container(
//         width: width * 0.45,
//         margin: EdgeInsets.symmetric(
//           vertical: height * 0.01,
//           horizontal: width * 0.01,
//         ),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(width * 0.04),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: width * 0.02,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.vertical(
//                 top: Radius.circular(width * 0.04),
//               ),
//               child: Image.network(
//                 product.productImage.isNotEmpty
//                     ? '${ApiConstants.imageurl}/${product.productImage.first}'
//                     : 'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
//                 height: height * 0.15,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             /// Content
//             Padding(
//               padding: EdgeInsets.all(width * 0.025),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     product.name,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontWeight: FontWeight.w700,
//                       fontSize: width * 0.035,
//                     ),
//                   ),
//                   SizedBox(height: height * 0.005),
//                   Text(
//                     product.description,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       color: Colors.grey,
//                       fontSize: width * 0.03,
//                     ),
//                   ),
//                   SizedBox(height: height * 0.001),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "₹${product.salePrice}",
//                         style: TextStyle(
//                           color: Colors.orange,
//                           fontWeight: FontWeight.bold,
//                           fontSize: width * 0.04,
//                         ),
//                       ),
//                       if (product.discount != "0.00" && product.discount != "0")
//                         Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: width * 0.02,
//                             vertical: height * 0.003,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.green.withOpacity(0.15),
//                             borderRadius: BorderRadius.circular(width * 0.025),
//                           ),
//                           child: Text(
//                             "Save ${product.discount}%",
//                             style: TextStyle(
//                               color: Colors.green,
//                               fontSize: width * 0.025,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                   SizedBox(height: height * 0.01),

//                   /// Add to Cart / Go to Cart
//                   SizedBox(
//                     width: double.infinity,
//                     child: AnimatedSwitcher(
//                       duration: const Duration(milliseconds: 300),
//                       child:
//                           isInCart
//                               ? OutlinedButton.icon(
//                                 key: const ValueKey("cart"),
//                                 onPressed:
//                                     () => Navigator.pushNamed(
//                                       context,
//                                       AppRoutes.cartscreen,
//                                     ),
//                                 icon: Icon(
//                                   Icons.check_circle,
//                                   color: Colors.green,
//                                   size: width * 0.05,
//                                 ),
//                                 label: Text(
//                                   'Go to Cart',
//                                   style: TextStyle(
//                                     color: Colors.green,
//                                     fontSize: width * 0.035,
//                                   ),
//                                 ),
//                               )
//                               : ElevatedButton(
//                                 key: const ValueKey("add"),
//                                 onPressed: () async {
//                                   final addToCartController =
//                                       Provider.of<AddToCartController>(
//                                         context,
//                                         listen: false,
//                                       );

//                                   final success = await addToCartController
//                                       .addToCart(product.id.toString());

//                                   if (success) {
//                                     await cartProvider.fetchCartItems();
//                                   }
//                                   Fluttertoast.showToast(
//                                     msg: addToCartController.message,
//                                   );
//                                 },
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: AppColors.primary,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(
//                                       width * 0.03,
//                                     ),
//                                   ),
//                                 ),
//                                 child: Text(
//                                   "Add to Cart",
//                                   style: TextStyle(
//                                     color: AppColors.white,
//                                     fontSize: width * 0.035,
//                                   ),
//                                 ),
//                               ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget serviceCard({
//     required String title,
//     required String rate,
//     required String description,
//     required double width,
//     required double height,
//     VoidCallback? onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         width: width * 0.5,
//         margin: const EdgeInsets.only(right: 14, bottom: 10),
//         padding: EdgeInsets.all(width * 0.04),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// 🔹 Title
//             Text(
//               title,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 fontWeight: FontWeight.w700,
//                 fontSize: width * 0.04,
//                 color: Colors.black87,
//               ),
//             ),

//             SizedBox(height: height * 0.006),

//             Text(
//               description,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//                 fontSize: width * 0.032,
//                 height: 1.3,
//               ),
//             ),
//             const Spacer(),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "₹$rate",
//                   style: TextStyle(
//                     color: Colors.orange.shade700,
//                     fontWeight: FontWeight.bold,
//                     fontSize: width * 0.042,
//                   ),
//                 ),
//                 Container(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: width * 0.04,
//                     vertical: height * 0.004,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.shade50,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     "Book Now",
//                     style: TextStyle(
//                       color: Colors.blue.shade700,
//                       fontSize: width * 0.03,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
