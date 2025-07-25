// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/Constants/app_colors.dart';
// import 'package:svr/models/response/cart_item_list_response.dart';
// import 'package:svr/roots/app_routes.dart';
// import 'package:svr/viewmodels/payment_controller.dart';
// import 'package:svr/viewmodels/place_order_controller.dart';
// import 'package:svr/viewmodels/product_controller.dart';
// import 'package:svr/viewmodels/remove_cart_item_provider.dart';
// import 'package:svr/viewmodels/update_quantity_controller.dart';
// import 'package:svr/viewmodels/user_profile_controller.dart';

// class BillingScreen extends StatefulWidget {
//   final List<CartItem> cartItems;

//   const BillingScreen({super.key, required this.cartItems});

//   @override
//   State<BillingScreen> createState() => _BillingScreenState();
// }

// class _BillingScreenState extends State<BillingScreen> {
//   late List<CartItem> _cartItems;
//   String? selectedAddress;

//   @override
//   void initState() {
//     super.initState();
//     _cartItems = List.from(widget.cartItems);

//     // Load initial address from profile
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final profile =
//           Provider.of<ProfileProvider>(context, listen: false).profile;
//       setState(() {
//         selectedAddress = profile?.address ?? "No address found";
//       });
//     });
//   }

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

//   double get totalAmount => originalTotal - totalDiscount + totalGST;

//   Future<void> _placeOrder() async {
//     final controller = Provider.of<OrderPlaceController>(
//       context,
//       listen: false,
//     );
//     final productController = Provider.of<ProductProvider>(
//       context,
//       listen: false,
//     );

//     final items =
//         _cartItems
//             .map(
//               (item) => {
//                 "product_id": item.product.id,
//                 "quantity": item.quantity,
//                 "price": item.product.salePrice,
//               },
//             )
//             .toList();

//     final requestData = {
//       "total_amount": totalAmount.toStringAsFixed(2),
//       "address": selectedAddress ?? "",
//       "items": items,
//     };

//     final success = await controller.placeOrder(requestData);

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text(controller.responseMessage)));

//     if (success) {
//       await productController.fetchProducts();
//       Navigator.pushNamedAndRemoveUntil(
//         context,
//         AppRoutes.dashboard,
//         (route) => false,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final placeOrderController = Provider.of<OrderPlaceController>(context);
//     final removeController = Provider.of<RemoveCartItemController>(context);
//     final updateController = Provider.of<UpdateCartQuantityController>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Cart"),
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
//                   /// Address Card
//                   Card(
//                     child: ListTile(
//                       leading: const Icon(
//                         Icons.location_on,
//                         color: Colors.redAccent,
//                       ),
//                       title: const Text("Deliver to"),
//                       subtitle: Builder(
//                         builder: (_) {
//                           final profile =
//                               Provider.of<ProfileProvider>(context).profile;
//                           if (profile == null)
//                             return const Text("Loading address...");
//                           return Text(
//                             "${profile.buildingName ?? ''}, ${profile.landmark ?? ''}, ${profile.address ?? ''}, ${profile.city ?? ''} - ${profile.pincode ?? ''}",
//                             style: const TextStyle(fontSize: 14),
//                           );
//                         },
//                       ),
//                       // trailing: TextButton(
//                       //   onPressed: _changeAddress,
//                       //   child: const Text("Change"),
//                       // ),
//                     ),
//                   ),

//                   const SizedBox(height: 10),

//                   /// Cart Items
//                   ..._cartItems.map((item) {
//                     final price = double.tryParse(item.product.salePrice) ?? 0;
//                     final discountPercent =
//                         double.tryParse(item.product.discount) ?? 0;
//                     final gstPercent = double.tryParse(item.product.gst) ?? 0;
//                     final offerPrice = price * (1 - discountPercent / 100);

//                     return Card(
//                       margin: const EdgeInsets.only(bottom: 10),
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             /// Product Image
//                             Container(
//                               height: 80,
//                               width: 80,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: Colors.grey[200],
//                                 image: DecorationImage(
//                                   image: NetworkImage(
//                                     item.product.imageUrl ?? '',
//                                   ),
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 12),

//                             /// Product Info
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     item.product.name,
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Row(
//                                     children: [
//                                       Text(
//                                         "₹${price.toStringAsFixed(0)}",
//                                         style: const TextStyle(
//                                           decoration:
//                                               TextDecoration.lineThrough,
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                       const SizedBox(width: 6),
//                                       Text(
//                                         "₹${offerPrice.toStringAsFixed(0)}",
//                                         style: const TextStyle(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       const SizedBox(width: 6),
//                                       Text(
//                                         "↓ ${discountPercent.toStringAsFixed(0)}%",
//                                         style: const TextStyle(
//                                           color: Colors.green,
//                                         ),
//                                       ),
//                                       const SizedBox(width: 6),
//                                       Text(
//                                         "+ ${gstPercent.toStringAsFixed(0)}% GST",
//                                         style: const TextStyle(
//                                           color: Colors.blue,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     "Delivery by Jul 26, Sat",
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           IconButton(
//                                             icon: const Icon(
//                                               Icons.remove_circle_outline,
//                                             ),
//                                             onPressed: () async {
//                                               if (item.quantity > 1 &&
//                                                   !updateController.isLoading) {
//                                                 final newQty =
//                                                     item.quantity - 1;
//                                                 final success =
//                                                     await updateController
//                                                         .updateQuantity(
//                                                           item.productId,
//                                                           newQty,
//                                                         );
//                                                 if (success) {
//                                                   setState(
//                                                     () =>
//                                                         item.quantity = newQty,
//                                                   );
//                                                 }
//                                               }
//                                             },
//                                           ),
//                                           Text(
//                                             "${item.quantity}",
//                                             style: const TextStyle(
//                                               fontSize: 16,
//                                             ),
//                                           ),
//                                           IconButton(
//                                             icon: const Icon(
//                                               Icons.add_circle_outline,
//                                             ),
//                                             onPressed: () async {
//                                               if (!updateController.isLoading) {
//                                                 final newQty =
//                                                     item.quantity + 1;
//                                                 final success =
//                                                     await updateController
//                                                         .updateQuantity(
//                                                           item.productId,
//                                                           newQty,
//                                                         );
//                                                 if (success) {
//                                                   setState(
//                                                     () =>
//                                                         item.quantity = newQty,
//                                                   );
//                                                 }
//                                               }
//                                             },
//                                           ),
//                                         ],
//                                       ),
//                                       IconButton(
//                                         icon: const Icon(
//                                           Icons.delete,
//                                           color: Colors.red,
//                                         ),
//                                         onPressed: () async {
//                                           final success = await removeController
//                                               .removeItem(item.productId);
//                                           if (success) {
//                                             setState(
//                                               () => _cartItems.remove(item),
//                                             );
//                                             ScaffoldMessenger.of(
//                                               context,
//                                             ).showSnackBar(
//                                               const SnackBar(
//                                                 content: Text("Item removed"),
//                                               ),
//                                             );
//                                           }
//                                         },
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }).toList(),

//                   /// Price Details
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
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               const Text("Price (items)"),
//                               Text("₹${originalTotal.toStringAsFixed(2)}"),
//                             ],
//                           ),
//                           const SizedBox(height: 4),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               const Text("Discount"),
//                               Text(
//                                 "- ₹${totalDiscount.toStringAsFixed(2)}",
//                                 style: const TextStyle(color: Colors.green),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 4),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               const Text("GST"),
//                               Text(
//                                 "+ ₹${totalGST.toStringAsFixed(2)}",
//                                 style: const TextStyle(color: Colors.blue),
//                               ),
//                             ],
//                           ),
//                           const Divider(thickness: 1.2),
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

//             /// Bottom Button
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
//                       Text(
//                         "₹${originalTotal.toStringAsFixed(2)}",
//                         style: const TextStyle(
//                           fontSize: 12,
//                           decoration: TextDecoration.lineThrough,
//                           color: Colors.grey,
//                         ),
//                       ),
//                     ],
//                   ),
//                   ElevatedButton(
//                     onPressed:
//                         placeOrderController.isLoading
//                             ? null
//                             : () {
//                               final profile =
//                                   Provider.of<ProfileProvider>(
//                                     context,
//                                     listen: false,
//                                   ).profile;
//                              final placeOrderController = Provider.of<OrderPlaceController>(context, listen: false);
// final paymentProvider = Provider.of<PaymentProvider>(context, listen: false);

// final orderId = await placeOrderController.createRazorpayOrder(totalAmount);

// if (orderId == null) {
//   ScaffoldMessenger.of(context).showSnackBar(
//     const SnackBar(content: Text("Failed to create Razorpay order")),
//   );
//   return;
// }

// paymentProvider.openCheckout(
//   amount: totalAmount,
//   orderId: orderId,
//   name: profile.name ?? "SVR User",
//   contact: profile.mobile ?? "0000000000",
//   email: profile.email ?? "test@example.com",
//   onPaymentSuccess: () async {
//     await _placeOrder();
//   },
//   onPaymentFailure: () {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Payment failed")),
//     );
//   },
// );


//                     // onPressed:
//                     //     placeOrderController.isLoading ? null : _placeOrder,
//                     // style: ElevatedButton.styleFrom(
//                     //   backgroundColor: Colors.amber[700],
//                     //   padding: const EdgeInsets.symmetric(
//                     //     horizontal: 30,
//                     //     vertical: 14,
//                     //   ),
//                     //   shape: RoundedRectangleBorder(
//                     //     borderRadius: BorderRadius.circular(8),
//                     //   ),
//                     // ),
//                     child:
//                         placeOrderController.isLoading
//                             ? const SizedBox(
//                               height: 20,
//                               width: 20,
//                               child: CircularProgressIndicator(strokeWidth: 2),
//                             )
//                             : const Text(
//                               "Place Order",
//                               style: TextStyle(color: Colors.black),
//                             ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
