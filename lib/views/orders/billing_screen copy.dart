// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/Constants/api_constants.dart';
// import 'package:svr/Constants/app_colors.dart';
// import 'package:svr/models/response/cart_item_list_response.dart';
// import 'package:svr/viewmodels/book_services_controller.dart';
// import 'package:svr/viewmodels/payment_controller.dart';
// import 'package:svr/viewmodels/place_order_controller.dart';
// import 'package:svr/viewmodels/product_controller.dart';
// import 'package:svr/viewmodels/remove_cart_item_provider.dart';
// import 'package:svr/viewmodels/update_quantity_controller.dart';
// import 'package:svr/viewmodels/user_profile_controller.dart';
// import 'package:svr/views/services/service_detail.dart';

// class BillingScreen extends StatefulWidget {
//   final List<CartItem>? cartItems;
//   final List<BillingServiceItem>? serviceItems; // For services

//   const BillingScreen({super.key, this.serviceItems, this.cartItems});

//   @override
//   State<BillingScreen> createState() => _BillingScreenState();
// }

// class _BillingScreenState extends State<BillingScreen> {
//   late List<CartItem> _cartItems;
//   String? selectedAddress;

//   @override
//   void initState() {
//     super.initState();
//     _cartItems = widget.cartItems ?? [];

//     // Load initial address from profile
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final profile =
//           Provider.of<ProfileProvider>(context, listen: false).profile;
//       setState(() {
//         selectedAddress = profile?.address ?? "No address found";
//       });
//     });
//   }

//   bool get isServiceBooking => widget.serviceItems != null && widget.serviceItems!.isNotEmpty;

//   double get originalTotal => _cartItems.fold(
//         0.0,
//         (sum, item) =>
//             sum + ((double.tryParse(item.product.salePrice) ?? 0) * item.quantity),
//       );

//   double get totalDiscount => _cartItems.fold(0.0, (sum, item) {
//         final price = double.tryParse(item.product.salePrice) ?? 0;
//         final discountPercent = double.tryParse(item.product.discount) ?? 0;
//         return sum + ((price * discountPercent / 100) * item.quantity);
//       });

//   double get totalGST => _cartItems.fold(0.0, (sum, item) {
//         final price = double.tryParse(item.product.salePrice) ?? 0;
//         final discountPercent = double.tryParse(item.product.discount) ?? 0;
//         final gstPercent = double.tryParse(item.product.gst) ?? 0;
//         final priceAfterDiscount = price * (1 - discountPercent / 100);
//         final gstAmount = (priceAfterDiscount * gstPercent / 100) * item.quantity;
//         return sum + gstAmount;
//       });

//   double get totalAmount {
//     if (isServiceBooking) {
//       // Sum of all service item prices
//       return widget.serviceItems!.fold(
//         0.0,
//         (sum, item) => sum + (double.tryParse(item.price) ?? 0),
//       );
//     } else {
//       return originalTotal - totalDiscount + totalGST;
//     }
//   }

//   Future<void> _placeOrder() async {
//     final profile =
//         Provider.of<ProfileProvider>(context, listen: false).profile;
//     if (profile == null) {
//       Fluttertoast.showToast(
//           msg: "User profile not loaded", backgroundColor: Colors.red);
//       return;
//     }

//     if (isServiceBooking) {
//       final bookingProvider =
//           Provider.of<ServicesBookingProvider>(context, listen: false);

//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (_) => const Center(child: CircularProgressIndicator()),
//       );

//       bool hasError = false;
//       for (var serviceItem in widget.serviceItems!) {
//         final success = await bookingProvider.bookService(
//           serviceId: serviceItem.id,
//           description: serviceItem.comment,
//         );
//         if (!success) hasError = true;
//       }

//       Navigator.pop(context);

//       if (hasError) {
//         Fluttertoast.showToast(
//           msg: bookingProvider.errorMessage,
//           backgroundColor: Colors.red,
//         );
//       } else {
//         Fluttertoast.showToast(
//           msg: 'Service booked successfully!',
//           backgroundColor: Colors.green,
//         );
//         Navigator.pop(context);
//       }
//     } else {
//       final controller =
//           Provider.of<OrderPlaceController>(context, listen: false);
//       final productController =
//           Provider.of<ProductProvider>(context, listen: false);

//       final items = _cartItems
//           .map(
//             (item) => {
//               "product_id": item.product.id,
//               "quantity": item.quantity,
//               "price": item.product.salePrice,
//             },
//           )
//           .toList();

//       final requestData = {
//         "total_amount": totalAmount.toStringAsFixed(2),
//         "address": selectedAddress ?? "",
//         "items": items,
//       };

//       final success = await controller.placeOrder(requestData);

//       Fluttertoast.showToast(
//         msg: controller.responseMessage,
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//       );

//       if (success) {
//         await productController.fetchProducts();
//         Navigator.pushNamedAndRemoveUntil(
//           context,
//           AppRoutes.dashboard,
//           (route) => false,
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final placeOrderController = Provider.of<OrderPlaceController>(context);
//     final removeController = Provider.of<RemoveCartItemController>(context);
//     final updateController = Provider.of<UpdateCartQuantityController>(context);
//     final paymentProvider = Provider.of<PaymentProvider>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(isServiceBooking ? "Book Service" : "My Cart"),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 padding: const EdgeInsets.all(12),
//                 children: [
//                   // Address Card
//                   Card(
//                     child: ListTile(
//                       leading: const Icon(Icons.location_on, color: Colors.redAccent),
//                       title: const Text("Deliver to"),
//                       subtitle: Text(selectedAddress ?? "Loading address..."),
//                     ),
//                   ),
//                   const SizedBox(height: 10),

//                   // Service Items
//                   if (isServiceBooking)
//                     ...widget.serviceItems!.map((serviceItem) {
//                       return Card(
//                         child: Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(serviceItem.name,
//                                   style: const TextStyle(
//                                       fontWeight: FontWeight.bold, fontSize: 16)),
//                               const SizedBox(height: 4),
//                               Text(serviceItem.comment),
//                               const SizedBox(height: 8),
//                               Text(
//                                 "Price: ₹${serviceItem.price}",
//                                 style: const TextStyle(
//                                     fontWeight: FontWeight.bold, color: Colors.green),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     })
//                   else
//                     ..._cartItems.map((item) {
//                       final price = double.tryParse(item.product.salePrice) ?? 0;
//                       final discountPercent =
//                           double.tryParse(item.product.discount) ?? 0;
//                       final gstPercent = double.tryParse(item.product.gst) ?? 0;
//                       final offerPrice = price * (1 - discountPercent / 100);
//                       return Card(
//                         margin: const EdgeInsets.only(bottom: 10),
//                         child: Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               // Product Image
//                               Container(
//                                 height: 80,
//                                 width: 80,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(8),
//                                   color: Colors.grey[200],
//                                   image: DecorationImage(
//                                     image: NetworkImage(
//                                       item.product.productImages.isNotEmpty
//                                           ? '${ApiConstants.imageurl}/${item.product.productImages[0].image}'
//                                           : 'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
//                                     ),
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               // Product Info
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       item.product.name,
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       children: [
//                                         Text(
//                                           "₹${price.toStringAsFixed(0)}",
//                                           style: const TextStyle(
//                                             decoration: TextDecoration.lineThrough,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         Text(
//                                           "₹${offerPrice.toStringAsFixed(0)}",
//                                           style: const TextStyle(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         Text(
//                                           "↓ ${discountPercent.toStringAsFixed(0)}%",
//                                           style: const TextStyle(
//                                             color: Colors.green,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         Text(
//                                           "+ ${gstPercent.toStringAsFixed(0)}% GST",
//                                           style: const TextStyle(
//                                             color: Colors.blue,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       "Delivery by Jul 26, Sat",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: Colors.grey[700],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     }).toList(),

//                   // Price Details
//                   Card(
//                     margin: const EdgeInsets.symmetric(vertical: 10),
//                     child: Padding(
//                       padding: const EdgeInsets.all(12),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             "Price Details",
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           if (!isServiceBooking) ...[
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Text("Price (items)"),
//                                 Text("₹${originalTotal.toStringAsFixed(2)}"),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Text("Discount"),
//                                 Text(
//                                   "- ₹${totalDiscount.toStringAsFixed(2)}",
//                                   style: const TextStyle(color: Colors.green),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Text("GST"),
//                                 Text(
//                                   "+ ₹${totalGST.toStringAsFixed(2)}",
//                                   style: const TextStyle(color: Colors.blue),
//                                 ),
//                               ],
//                             ),
//                             const Divider(thickness: 1.2),
//                           ],
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               const Text(
//                                 "Total Amount",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               Text(
//                                 "₹${totalAmount.toStringAsFixed(2)}",
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.green,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Bottom Button
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "₹${totalAmount.toStringAsFixed(2)}",
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       if (!isServiceBooking)
//                         Text(
//                           "₹${originalTotal.toStringAsFixed(2)}",
//                           style: const TextStyle(
//                             fontSize: 12,
//                             decoration: TextDecoration.lineThrough,
//                             color: Colors.grey,
//                           ),
//                         ),
//                     ],
//                   ),
//                   ElevatedButton(
//                     onPressed: placeOrderController.isLoading
//                         ? null
//                         : () {
//                             final profile =
//                                 Provider.of<ProfileProvider>(context, listen: false).profile;
//                             final paymentProvider =
//                                 Provider.of<PaymentProvider>(context, listen: false);

//                             if (profile == null) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text("User profile not loaded"),
//                                 ),
//                               );
//                               return;
//                             }

//                             paymentProvider.openCheckout(
//                               amount: totalAmount,
//                               name: profile.name ?? "SVR User",
//                               contact: profile.mobile ?? "0000000000",
//                               email: profile.email ?? "test@example.com",
//                               onPaymentSuccess: () async {
//                                 await _placeOrder();
//                               },
//                               onPaymentFailure: () {
//                                 // optionally handle failure
//                               },
//                             );
//                           },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.amber[700],
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 30,
//                         vertical: 8,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                     ),
//                     child: placeOrderController.isLoading
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(strokeWidth: 2),
//                           )
//                         : const Text(
//                             "Place Order",
//                             style: TextStyle(
//                               color: AppColors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                   ),
                
//                   // ElevatedButton(

//                   //   onPressed: placeOrderController.isLoading
//                   //       ? null
//                   //       : () {
//                   //           paymentProvider.openCheckout(
//                   //             amount: totalAmount,
//                   //             name: profile?.name ?? "SVR User",
//                   //             contact: profile?.mobile ?? "0000000000",
//                   //             email: profile?.email ?? "test@example.com",
//                   //             onPaymentSuccess: () async {
//                   //               await _placeOrder();
//                   //             },
//                   //             onPaymentFailure: () {},
//                   //           );
//                   //         },
//                   //   style: ElevatedButton.styleFrom(
//                   //     backgroundColor: Colors.amber[700],
//                   //     padding: const EdgeInsets.symmetric(
//                   //       horizontal: 30,
//                   //       vertical: 8,
//                   //     ),
//                   //     shape: RoundedRectangleBorder(
//                   //       borderRadius: BorderRadius.circular(25),
//                   //     ),
//                   //   ),
//                   //   child: placeOrderController.isLoading
//                   //       ? const SizedBox(
//                   //           height: 20,
//                   //           width: 20,
//                   //           child: CircularProgressIndicator(strokeWidth: 2),
//                   //         )
//                   //       : const Text(
//                   //           "Place Order",
//                   //           style: TextStyle(
//                   //             color: AppColors.white,
//                   //             fontWeight: FontWeight.bold,
//                   //           ),
//                   //         ),
//                   // ),
                
                
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
