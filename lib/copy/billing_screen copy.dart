// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/Constants/api_constants.dart';
// import 'package:svr/Constants/app_colors.dart';
// import 'package:svr/models/response/cart_item_list_response.dart';
// import 'package:svr/roots/app_routes.dart';
// import 'package:svr/viewmodels/payment_controller.dart';
// import 'package:svr/viewmodels/place_order_controller.dart';
// import 'package:svr/viewmodels/product_controller.dart';
// import 'package:svr/viewmodels/remove_cart_item_provider.dart';
// import 'package:svr/viewmodels/update_quantity_controller.dart';
// import 'package:svr/viewmodels/user_profile_controller.dart';
// import 'package:svr/viewmodels/book_services_controller.dart';
// import 'package:svr/viewmodels/verify_payment_provider.dart';
// import 'package:svr/views/services/service_detail.dart';

// class BillingScreen extends StatefulWidget {
//   final List<CartItem>? cartItems;
//   final BillingServiceItem? serviceItem;

//   const BillingScreen({super.key, this.cartItems, this.serviceItem});

//   @override
//   State<BillingScreen> createState() => _BillingScreenState();
// }

// class _BillingScreenState extends State<BillingScreen> {
//   late List<CartItem> _cartItems;
//   String? selectedAddress;

//   // Payment mode: 'cod' or 'online'
//   String selectedPaymentMode = 'cod';

//   @override
//   void initState() {
//     super.initState();
//     _cartItems = widget.cartItems ?? [];

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final profile =
//           Provider.of<ProfileProvider>(context, listen: false).profile;
//       setState(() {
//         selectedAddress = profile?.address ?? "No address found";
//       });
//     });
//   }

//   bool get isServiceBooking => widget.serviceItem != null;

//   double get originalTotal => _cartItems.fold(
//     0.0,
//     (sum, item) =>
//         sum + ((double.tryParse(item.product.salePrice) ?? 0) * item.quantity),
//   );

//   double get totalDiscount => _cartItems.fold(0.0, (sum, item) {
//     final price = double.tryParse(item.product.salePrice) ?? 0;
//     final discountPercent = double.tryParse(item.product.discount) ?? 0;
//     return sum + ((price * discountPercent / 100) * item.quantity);
//   });

//   double get totalGST => _cartItems.fold(0.0, (sum, item) {
//     final price = double.tryParse(item.product.salePrice) ?? 0;
//     final discountPercent = double.tryParse(item.product.discount) ?? 0;
//     final gstPercent = double.tryParse(item.product.gst) ?? 0;
//     final priceAfterDiscount = price * (1 - discountPercent / 100);
//     final gstAmount = (priceAfterDiscount * gstPercent / 100) * item.quantity;
//     return sum + gstAmount;
//   });

//   double get totalAmount {
//     if (isServiceBooking) {
//       return double.tryParse(widget.serviceItem!.service.rate) ?? 0.0;
//     } else {
//       return originalTotal - totalDiscount + totalGST;
//     }
//   }

//   Future<void> _placeOrder() async {
//     if (isServiceBooking) {
//       final bookingProvider = Provider.of<ServicesBookingProvider>(
//         context,
//         listen: false,
//       );

//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (_) => const Center(child: CircularProgressIndicator()),
//       );

//       await bookingProvider.bookService(
//         serviceId: widget.serviceItem!.service.id,
//         description: widget.serviceItem!.comment,
//       );

//       Navigator.pushNamedAndRemoveUntil(
//         context,
//         AppRoutes.dashboard,
//         (route) => false,
//       );
//       if (bookingProvider.errorMessage.isNotEmpty) {
//         Fluttertoast.showToast(
//           msg: bookingProvider.errorMessage,
//           backgroundColor: Colors.red,
//         );
//       } else {
//         Fluttertoast.showToast(
//           msg: bookingProvider.bookingResponse?.message ?? 'Service booked!',
//           backgroundColor: Colors.green,
//         );
//         Navigator.pushNamedAndRemoveUntil(
//           context,
//           AppRoutes.dashboard,
//           (route) => false,
//         );
//       }
//     } else {
//       final controller = Provider.of<OrderPlaceController>(
//         context,
//         listen: false,
//       );
//       final productController = Provider.of<ProductProvider>(
//         context,
//         listen: false,
//       );

//       final items =
//           _cartItems
//               .map(
//                 (item) => {
//                   "product_id": item.product.id,
//                   "quantity": item.quantity,
//                   "price": item.product.salePrice,
//                 },
//               )
//               .toList();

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
//                   Card(
//                     child: ListTile(
//                       leading: const Icon(
//                         Icons.location_on,
//                         color: Colors.redAccent,
//                       ),
//                       title: const Text("Deliver to"),
//                       subtitle: Text(selectedAddress ?? "Loading address..."),
//                     ),
//                   ),
//                   const SizedBox(height: 10),

//                   if (isServiceBooking)
//                     Card(
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               widget.serviceItem!.service.name,
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(widget.serviceItem!.comment),
//                             const SizedBox(height: 8),
//                             Text(
//                               "Price: ₹${widget.serviceItem!.service.rate}",
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.green,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     )
//                   else
//                     ..._cartItems.map((item) {
//                       final price =
//                           double.tryParse(item.product.salePrice) ?? 0;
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
//                                             decoration:
//                                                 TextDecoration.lineThrough,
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
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             IconButton(
//                                               icon: const Icon(
//                                                 Icons.remove_circle_outline,
//                                                 size: 20,
//                                               ),
//                                               onPressed: () async {
//                                                 if (item.quantity > 1 &&
//                                                     !updateController
//                                                         .isLoading) {
//                                                   final newQty =
//                                                       item.quantity - 1;
//                                                   final success =
//                                                       await updateController
//                                                           .updateQuantity(
//                                                             item.productId,
//                                                             newQty,
//                                                           );
//                                                   if (success) {
//                                                     setState(
//                                                       () =>
//                                                           item.quantity =
//                                                               newQty,
//                                                     );
//                                                   }
//                                                 }
//                                               },
//                                             ),
//                                             Text(
//                                               "${item.quantity}",
//                                               style: const TextStyle(
//                                                 fontSize: 16,
//                                               ),
//                                             ),
//                                             IconButton(
//                                               icon: const Icon(
//                                                 Icons.add_circle_outline,
//                                                 size: 20,
//                                               ),
//                                               onPressed: () async {
//                                                 if (!updateController
//                                                     .isLoading) {
//                                                   final newQty =
//                                                       item.quantity + 1;
//                                                   final success =
//                                                       await updateController
//                                                           .updateQuantity(
//                                                             item.productId,
//                                                             newQty,
//                                                           );
//                                                   if (success) {
//                                                     setState(
//                                                       () =>
//                                                           item.quantity =
//                                                               newQty,
//                                                     );
//                                                   }
//                                                 }
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                         IconButton(
//                                           icon: const Icon(
//                                             Icons.delete,
//                                             color: Colors.red,
//                                           ),
//                                           onPressed: () async {
//                                             final success =
//                                                 await removeController
//                                                     .removeItem(item.productId);
//                                             if (success) {
//                                               setState(
//                                                 () => _cartItems.remove(item),
//                                               );
//                                               ScaffoldMessenger.of(
//                                                 context,
//                                               ).showSnackBar(
//                                                 const SnackBar(
//                                                   content: Text("Item removed"),
//                                                 ),
//                                               );
//                                             }
//                                           },
//                                         ),
//                                       ],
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

//             // Payment mode selection (modern toggle)
//             Container(
//               margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               padding: const EdgeInsets.all(4),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Row(
//                 children: [
//                   _paymentOption("Pay on Delivery", 'cod'),
//                   _paymentOption("Online Payment", 'online'),
//                 ],
//               ),
//             ),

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
//                     onPressed:
//                         placeOrderController.isLoading
//                             ? null
//                             : () async {
//                               final orderController =
//                                   Provider.of<OrderPlaceController>(
//                                     context,
//                                     listen: false,
//                                   );
//                               final paymentProvider =
//                                   Provider.of<PaymentProvider>(
//                                     context,
//                                     listen: false,
//                                   );
//                               final profile =
//                                   Provider.of<ProfileProvider>(
//                                     context,
//                                     listen: false,
//                                   ).profile;

//                               if (selectedPaymentMode == 'cod') {
//                                 // ✅ COD Flow
//                                 final requestData = {
//                                   "total_amount": totalAmount.toStringAsFixed(
//                                     2,
//                                   ),
//                                   "address": selectedAddress ?? "",
//                                   "items":
//                                       _cartItems
//                                           .map(
//                                             (item) => {
//                                               "product_id": item.product.id,
//                                               "quantity": item.quantity,
//                                               "price": item.product.salePrice,
//                                             },
//                                           )
//                                           .toList(),
//                                   "payment_mode": "cod",
//                                 };

//                                 final success = await orderController
//                                     .placeOrder(requestData);
//                                 Fluttertoast.showToast(
//                                   msg: orderController.responseMessage,
//                                   backgroundColor:
//                                       success ? Colors.green : Colors.red,
//                                 );
//                                 if (success) {
//                                   Navigator.pushNamedAndRemoveUntil(
//                                     context,
//                                     AppRoutes.dashboard,
//                                     (route) => false,
//                                   );
//                                 }
//                               } else {
//                                 // 🔹 Online Payment Flow
//                                 final razorpayOrder = await orderController
//                                     .placeOrder(
//                                       amount: totalAmount.toStringAsFixed(2),
//                                     );

//                                 if (razorpayOrder == null) {
//                                   Fluttertoast.showToast(
//                                     msg: "Failed to create Razorpay order",
//                                     backgroundColor: Colors.red,
//                                   );
//                                   return;
//                                 }

//                                 final verifyProvider =
//                                     Provider.of<RazorpayVerifyProvider>(
//                                       context,
//                                       listen: false,
//                                     );

//                                 paymentProvider.openCheckout(
//                                   amount: totalAmount,
//                                   name: profile?.name ?? "SVR User",
//                                   contact: profile?.mobile ?? "0000000000",
//                                   email: profile?.email ?? "test@example.com",
//                                   razorpayKey: razorpayOrder.'razorpayKey',
//                                   orderId: razorpayOrder['orderId'],
//                                   onPaymentSuccess: (response) async {
//                                     // 🔹 Step 3: Verify Payment
//                                     final verified = await verifyProvider
//                                         .verifyPayment(
//                                           rzpOrderId: response.orderId ?? "",
//                                           rzpPaymentId:
//                                               response.paymentId ?? "",
//                                           rzpSignature:
//                                               response.signature ?? "",
//                                           amount: (totalAmount * 100).toInt(),
//                                         );

//                                     if (verified) {
//                                       // 🔹 Step 4: Place Order
//                                       final requestData = {
//                                         "total_amount": totalAmount
//                                             .toStringAsFixed(2),
//                                         "address": selectedAddress ?? "",
//                                         "items":
//                                             _cartItems
//                                                 .map(
//                                                   (item) => {
//                                                     "product_id":
//                                                         item.product.id,
//                                                     "quantity": item.quantity,
//                                                     "price":
//                                                         item.product.salePrice,
//                                                   },
//                                                 )
//                                                 .toList(),
//                                         "payment_mode": "online",
//                                         "payment_id": response.paymentId,
//                                       };

//                                       final success = await orderController
//                                           .placeOrder(requestData);
//                                       Fluttertoast.showToast(
//                                         msg: orderController.responseMessage,
//                                         backgroundColor:
//                                             success ? Colors.green : Colors.red,
//                                       );
//                                       if (success) {
//                                         Navigator.pushNamedAndRemoveUntil(
//                                           context,
//                                           AppRoutes.dashboard,
//                                           (route) => false,
//                                         );
//                                       }
//                                     } else {
//                                       Fluttertoast.showToast(
//                                         msg: "Payment verification failed",
//                                         backgroundColor: Colors.red,
//                                       );
//                                     }
//                                   },
//                                   onPaymentFailure: () {
//                                     Fluttertoast.showToast(
//                                       msg: "Payment failed",
//                                       backgroundColor: Colors.red,
//                                     );
//                                   },
//                                 );
//                               }
//                             },

//                     child: Text(
//                       selectedPaymentMode == 'online'
//                           ? "Pay Now"
//                           : "Place Order",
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

//   Widget _paymentOption(String label, String mode) {
//     final bool isSelected = selectedPaymentMode == mode;
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             selectedPaymentMode = mode;
//           });
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           decoration: BoxDecoration(
//             color: isSelected ? AppColors.primary : Colors.transparent,
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: isSelected ? Colors.white : Colors.black87,
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
