// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:provider/provider.dart';
// import 'package:svrwatersystem/roots/app_routes.dart';
// import 'package:svrwatersystem/viewmodels/payment_controller.dart';
// import 'package:svrwatersystem/viewmodels/place_order_controller.dart';
// import 'package:svrwatersystem/viewmodels/product_controller.dart';
// import 'package:svrwatersystem/viewmodels/user_profile_controller.dart';
// import 'package:svrwatersystem/viewmodels/verify_payment_provider.dart';
// import 'package:svrwatersystem/models/response/cart_item_list_response.dart';

// class BottomActionButton extends StatelessWidget {
//   final String selectedPaymentMode;
//   final double totalAmount;
//   final double originalTotal;
//   final List<CartItem> cartItems;
//   final String? selectedAddress;
//   final bool isServiceBooking;
//   final dynamic serviceItem;

//   const BottomActionButton({
//     super.key,
//     required this.selectedPaymentMode,
//     required this.totalAmount,
//     required this.originalTotal,
//     required this.cartItems,
//     required this.selectedAddress,
//     required this.isServiceBooking,
//     this.serviceItem,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final orderController = Provider.of<PlaceOrderController>(context, listen: false);
//     final paymentProvider = Provider.of<PaymentProvider>(context, listen: false);
//     final profile = Provider.of<ProfileProvider>(context, listen: false).profile;
//     final verifyProvider = Provider.of<RazorpayVerifyProvider>(context, listen: false);
//     final productController = Provider.of<ProductProvider>(context, listen: false);

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("₹${totalAmount.toStringAsFixed(2)}",
//                   style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               if (!isServiceBooking)
//                 Text("₹${originalTotal.toStringAsFixed(2)}",
//                     style: const TextStyle(
//                         fontSize: 12,
//                         decoration: TextDecoration.lineThrough,
//                         color: Colors.grey)),
//             ],
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               if (selectedPaymentMode == 'cod') {
//                 // ✅ COD Flow
//                 final requestData = {
//                   "total_amount": totalAmount.toStringAsFixed(2),
//                   "address": selectedAddress ?? "",
//                   "items": cartItems
//                       .map((item) => {
//                             "product_id": item.product.id,
//                             "quantity": item.quantity,
//                             "price": item.product.salePrice,
//                           })
//                       .toList(),
//                   "payment_mode": "cash", // 🔹 API me "cash" expected hai
//                 };

//                 final success = await orderController.placeOrder(requestData);
//                 Fluttertoast.showToast(
//                   msg: orderController.responseMessage,
//                   backgroundColor: success != null ? Colors.green : Colors.red,
//                 );

//                 if (success != null) {
//                   await productController.fetchProducts();
//                   Navigator.pushNamedAndRemoveUntil(
//                       context, AppRoutes.dashboard, (route) => false);
//                 }
//               } else {
//                 // ✅ Online Flow
//                 final orderResponse = await orderController.placeOrder({
//                   "total_amount": totalAmount.toStringAsFixed(2),
//                   "address": selectedAddress ?? "",
//                   "items": cartItems
//                       .map((item) => {
//                             "product_id": item.product.id,
//                             "quantity": item.quantity,
//                             "price": item.product.salePrice,
//                           })
//                       .toList(),
//                   "payment_mode": "online",
//                 });

//                 if (orderResponse == null ||
//                     orderResponse.data?.razorpayKey == null) {
//                   Fluttertoast.showToast(
//                       msg: "Failed to create Razorpay order",
//                       backgroundColor: Colors.red);
//                   return;
//                 }

//                 paymentProvider.openCheckout(
//                   amount: totalAmount,
//                   name: profile?.name ?? "SVR User",
//                   contact: profile?.mobile ?? "0000000000",
//                   email: profile?.email ?? "test@example.com",
//                   orderNo: orderResponse.data!.order.orderNo, // ✅ orderNo use karna
//                   razorpayKey: orderResponse.data!.razorpayKey!,
//                   onPaymentSuccess: (paymentId, signature, orderNo) async {
//                     // ✅ Razorpay callback se aayega
//                     final verified = await verifyProvider.verifyPayment(
//                       rzpOrderId: orderNo,
//                       rzpPaymentId: paymentId,
//                       rzpSignature: signature,
//                       amount: (totalAmount * 100).toInt(),
//                     );

//                     if (verified) {
//                       final requestData = {
//                         "total_amount": totalAmount.toStringAsFixed(2),
//                         "address": selectedAddress ?? "",
//                         "items": cartItems
//                             .map((item) => {
//                                   "product_id": item.product.id,
//                                   "quantity": item.quantity,
//                                   "price": item.product.salePrice,
//                                 })
//                             .toList(),
//                         "payment_mode": "online",
//                         "payment_id": paymentId, // ✅ actual paymentId
//                       };

//                       final success = await orderController.placeOrder(requestData);
//                       Fluttertoast.showToast(
//                         msg: orderController.responseMessage,
//                         backgroundColor: success != null ? Colors.green : Colors.red,
//                       );

//                       if (success != null) {
//                         Navigator.pushNamedAndRemoveUntil(
//                             context, AppRoutes.dashboard, (route) => false);
//                       }
//                     } else {
//                       Fluttertoast.showToast(
//                           msg: "Payment verification failed",
//                           backgroundColor: Colors.red);
//                     }
//                   },
//                   onPaymentFailure: () {
//                     Fluttertoast.showToast(
//                         msg: "Payment failed", backgroundColor: Colors.red);
//                   },
//                 );
//               }
//             },
//             child: Text(selectedPaymentMode == 'online' ? "Pay Now" : "Place Order"),
//           ),
//         ],
//       ),
//     );
//   }
// }
