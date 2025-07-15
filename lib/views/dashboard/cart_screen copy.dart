// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:svr/Constants/app_colors.dart';
// // import 'package:svr/viewmodels/cart_item_list.dart';
// // import 'package:svr/viewmodels/remove_cart_item_provider.dart';
// // import 'package:svr/viewmodels/update_quantity_controller.dart';

// // class CartScreen extends StatefulWidget {
// //   const CartScreen({super.key});

// //   @override
// //   State<CartScreen> createState() => _CartScreenState();
// // }

// // class _CartScreenState extends State<CartScreen> {
// //   @override
// //   void initState() {
// //     super.initState();
// //     // ✅ yahi missing hai
// //     Provider.of<CartItemController>(context, listen: false).fetchCartItems();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final cartProvider = Provider.of<CartItemController>(context);
// //     final updateController = Provider.of<UpdateCartQuantityController>(context);
// //     final removeCartItemController = Provider.of<RemoveCartItemController>(
// //       context,
// //     );

// //     double totalPrice = cartProvider.cartItems.fold(
// //       0.0,
// //       (sum, item) =>
// //           sum + (double.tryParse(item.product.salePrice) ?? 0) * item.quantity,
// //     );

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text(
// //           "Your Cart",
// //           style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
// //         ),
// //         backgroundColor: AppColors.primary,
// //         iconTheme: const IconThemeData(color: Colors.black),
// //         elevation: 1,
// //         automaticallyImplyLeading: false,
// //       ),
// //       body: SafeArea(
// //         child:
// //             cartProvider.isLoading
// //                 ? const Center(child: CircularProgressIndicator())
// //                 : cartProvider.cartItems.isEmpty
// //                 ? const Center(child: Text("Your cart is empty"))
// //                 : Stack(
// //                   children: [
// //                     Padding(
// //                       padding: const EdgeInsets.only(bottom: 120),
// //                       child: ListView.builder(
// //                         padding: const EdgeInsets.all(12),
// //                         itemCount: cartProvider.cartItems.length,
// //                         itemBuilder: (context, index) {
// //                           final item = cartProvider.cartItems[index];
// //                           return Card(
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(12),
// //                             ),
// //                             margin: const EdgeInsets.only(bottom: 12),
// //                             child: Padding(
// //                               padding: const EdgeInsets.all(12),
// //                               child: Row(
// //                                 children: [
// //                                   ClipRRect(
// //                                     borderRadius: BorderRadius.circular(8),
// //                                     child: Image.network(
// //                                       item.product.imageUrl ??
// //                                           'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
// //                                       width: 70,
// //                                       height: 70,
// //                                       fit: BoxFit.cover,
// //                                     ),
// //                                   ),
// //                                   const SizedBox(width: 12),
// //                                   Expanded(
// //                                     child: Column(
// //                                       crossAxisAlignment:
// //                                           CrossAxisAlignment.start,
// //                                       children: [
// //                                         Text(
// //                                           item.product.name,
// //                                           style: const TextStyle(
// //                                             fontSize: 16,
// //                                             fontWeight: FontWeight.w600,
// //                                           ),
// //                                         ),
// //                                         const SizedBox(height: 6),
// //                                         Text(
// //                                           '₹${item.product.salePrice}',
// //                                           style: const TextStyle(
// //                                             color: Colors.green,
// //                                             fontWeight: FontWeight.bold,
// //                                           ),
// //                                         ),
// //                                         const SizedBox(height: 8),
// //                                         Row(
// //                                           mainAxisAlignment:
// //                                               MainAxisAlignment.spaceBetween,
// //                                           children: [
// //                                             Row(
// //                                               children: [
// //                                                 IconButton(
// //                                                   onPressed: () async {
// //                                                     if (item.quantity > 1) {
// //                                                       final success =
// //                                                           await updateController
// //                                                               .updateQuantity(
// //                                                                 item.id,
// //                                                                 item.quantity -
// //                                                                     1,
// //                                                               );
// //                                                       if (success) {
// //                                                         cartProvider
// //                                                             .fetchCartItems();
// //                                                       } else {
// //                                                         ScaffoldMessenger.of(
// //                                                           context,
// //                                                         ).showSnackBar(
// //                                                           SnackBar(
// //                                                             content: Text(
// //                                                               updateController
// //                                                                   .responseMessage,
// //                                                             ),
// //                                                           ),
// //                                                         );
// //                                                       }
// //                                                     }
// //                                                   },
// //                                                   icon: const Icon(
// //                                                     Icons.remove_circle_outline,
// //                                                   ),
// //                                                 ),
// //                                                 Text(
// //                                                   item.quantity.toString(),
// //                                                   style: const TextStyle(
// //                                                     fontSize: 16,
// //                                                   ),
// //                                                 ),
// //                                                 IconButton(
// //                                                   onPressed: () async {
// //                                                     final success =
// //                                                         await updateController
// //                                                             .updateQuantity(
// //                                                               item.id,
// //                                                               item.quantity + 1,
// //                                                             );
// //                                                     if (success) {
// //                                                       cartProvider
// //                                                           .fetchCartItems();
// //                                                     } else {
// //                                                       ScaffoldMessenger.of(
// //                                                         context,
// //                                                       ).showSnackBar(
// //                                                         SnackBar(
// //                                                           content: Text(
// //                                                             updateController
// //                                                                 .responseMessage,
// //                                                           ),
// //                                                         ),
// //                                                       );
// //                                                     }
// //                                                   },
// //                                                   icon: const Icon(
// //                                                     Icons.add_circle_outline,
// //                                                   ),
// //                                                 ),
// //                                               ],
// //                                             ),
// //                                             TextButton.icon(
// //                                               onPressed: () async {
// //                                                 final success =
// //                                                     await removeCartItemController
// //                                                         .removeItem(item.id);
// //                                                 if (success) {
// //                                                   cartProvider
// //                                                       .fetchCartItems(); // Refresh cart list
// //                                                 } else {
// //                                                   ScaffoldMessenger.of(
// //                                                     context,
// //                                                   ).showSnackBar(
// //                                                     SnackBar(
// //                                                       content: Text(
// //                                                         removeCartItemController
// //                                                             .responseMessage,
// //                                                       ),
// //                                                     ),
// //                                                   );
// //                                                 }
// //                                               },
// //                                               icon: const Icon(
// //                                                 Icons.delete_outline,
// //                                                 color: Colors.red,
// //                                               ),
// //                                               label: const Text(
// //                                                 "Remove",
// //                                                 style: TextStyle(
// //                                                   color: Colors.red,
// //                                                 ),
// //                                               ),
// //                                             ),
// //                                           ],
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           );
// //                         },
// //                       ),
// //                     ),
// //                     Positioned(
// //                       left: 0,
// //                       right: 0,
// //                       bottom: 0,
// //                       child: Container(
// //                         padding: const EdgeInsets.symmetric(
// //                           horizontal: 16,
// //                           vertical: 14,
// //                         ),
// //                         decoration: const BoxDecoration(
// //                           color: Colors.white,
// //                           boxShadow: [
// //                             BoxShadow(
// //                               color: Colors.black12,
// //                               blurRadius: 8,
// //                               offset: Offset(0, -1),
// //                             ),
// //                           ],
// //                         ),
// //                         child: Column(
// //                           mainAxisSize: MainAxisSize.min,
// //                           children: [
// //                             Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 const Text(
// //                                   "Total",
// //                                   style: TextStyle(
// //                                     fontSize: 18,
// //                                     fontWeight: FontWeight.bold,
// //                                   ),
// //                                 ),
// //                                 Text(
// //                                   "₹${totalPrice.toStringAsFixed(2)}",
// //                                   style: const TextStyle(
// //                                     fontSize: 18,
// //                                     fontWeight: FontWeight.bold,
// //                                     color: Colors.green,
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                             const SizedBox(height: 12),
// //                             SizedBox(
// //                               width: double.infinity,
// //                               child: ElevatedButton(
// //                                 onPressed: () {
// //                                   // Handle checkout here
// //                                 },
// //                                 style: ElevatedButton.styleFrom(
// //                                   backgroundColor: Colors.blueAccent,
// //                                   padding: const EdgeInsets.symmetric(
// //                                     vertical: 14,
// //                                   ),
// //                                   shape: RoundedRectangleBorder(
// //                                     borderRadius: BorderRadius.circular(12),
// //                                   ),
// //                                 ),
// //                                 child: const Text(
// //                                   "Proceed to Checkout",
// //                                   style: TextStyle(
// //                                     color: Colors.white,
// //                                     fontSize: 16,
// //                                   ),
// //                                 ),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //       ),
// //     );
// //   }
// // }




// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/Constants/app_colors.dart';
// import 'package:svr/viewmodels/cart_item_list.dart';
// import 'package:svr/viewmodels/remove_cart_item_provider.dart';
// import 'package:svr/viewmodels/update_quantity_controller.dart';

// class CartScreen extends StatefulWidget {
//   const CartScreen({super.key});

//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   late RemoveCartItemController removeController;

//   @override
//   void initState() {
//     super.initState();
//     removeController = Provider.of<RemoveCartItemController>(context, listen: false);
//     Provider.of<CartItemController>(context, listen: false).fetchCartItems();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final cartProvider = Provider.of<CartItemController>(context);
//     final updateController = Provider.of<UpdateCartQuantityController>(context);

//     double totalPrice = cartProvider.cartItems.fold(
//       0.0,
//       (sum, item) => sum + (double.tryParse(item.product.salePrice) ?? 0) * item.quantity,
//     );

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Your Cart",
//           style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: AppColors.primary,
//         iconTheme: const IconThemeData(color: Colors.black),
//         elevation: 1,
//         automaticallyImplyLeading: false,
//       ),
//       body: SafeArea(
//         child: cartProvider.isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : cartProvider.cartItems.isEmpty
//                 ? const Center(child: Text("Your cart is empty"))
//                 : Stack(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(bottom: 120),
//                         child: ListView.builder(
//                           padding: const EdgeInsets.all(12),
//                           itemCount: cartProvider.cartItems.length,
//                           itemBuilder: (context, index) {
//                             final item = cartProvider.cartItems[index];
//                             return Card(
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               margin: const EdgeInsets.only(bottom: 12),
//                               child: Padding(
//                                 padding: const EdgeInsets.all(12),
//                                 child: Row(
//                                   children: [
//                                     ClipRRect(
//                                       borderRadius: BorderRadius.circular(8),
//                                       child: Image.network(
//                                         item.product.imageUrl ??
//                                             'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
//                                         width: 70,
//                                         height: 70,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 12),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             item.product.name,
//                                             style: const TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.w600,
//                                             ),
//                                           ),
//                                           const SizedBox(height: 6),
//                                           Text(
//                                             '₹${item.product.salePrice}',
//                                             style: const TextStyle(
//                                               color: Colors.green,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                           const SizedBox(height: 8),
//                                           Row(
//                                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Row(
//                                                 children: [
//                                                   IconButton(
//                                                     onPressed: () async {
//                                                       if (item.quantity > 1) {
//                                                         setState(() => item.quantity--); // Instant feedback
//                                                         final success = await updateController.updateQuantity(
//                                                           item.id,
//                                                           item.quantity,
//                                                         );
//                                                         // if (!success) {
//                                                         //   cartProvider.fetchCartItems();
//                                                         // s}
//                                                       }
//                                                     },
//                                                     icon: const Icon(Icons.remove_circle_outline),
//                                                   ),
//                                                   Text(
//                                                     item.quantity.toString(),
//                                                     style: const TextStyle(fontSize: 16),
//                                                   ),
//                                                   IconButton(
//                                                     onPressed: () async {
//                                                       setState(() => item.quantity++); // Instant feedback
//                                                       final success = await updateController.updateQuantity(
//                                                         item.id,
//                                                         item.quantity,
//                                                       );
//                                                       // if (!success) {
//                                                       //   cartProvider.fetchCartItems();
//                                                       // }
//                                                     },
//                                                     icon: const Icon(Icons.add_circle_outline),
//                                                   ),
//                                                 ],
//                                               ),
//                                               TextButton.icon(
//                                                 onPressed: () async {
//                                                   final success = await removeController.removeItem(item.id);
//                                                   if (success) {
//                                                     cartProvider.fetchCartItems(); // Refresh list
//                                                   } else {
//                                                     ScaffoldMessenger.of(context).showSnackBar(
//                                                       SnackBar(
//                                                         content: Text(removeController.responseMessage),
//                                                       ),
//                                                     );
//                                                   }
//                                                 },
//                                                 icon: const Icon(Icons.delete_outline, color: Colors.red),
//                                                 label: const Text("Remove", style: TextStyle(color: Colors.red)),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       Positioned(
//                         left: 0,
//                         right: 0,
//                         bottom: 0,
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                           decoration: const BoxDecoration(
//                             color: Colors.white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black12,
//                                 blurRadius: 8,
//                                 offset: Offset(0, -1),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   const Text(
//                                     "Total",
//                                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                                   ),
//                                   Text(
//                                     "₹${totalPrice.toStringAsFixed(2)}",
//                                     style: const TextStyle(
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.green,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 12),
//                               SizedBox(
//                                 width: double.infinity,
//                                 child: ElevatedButton(
//                                   onPressed: () {
//                                     // Handle checkout here
//                                   },
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: Colors.blueAccent,
//                                     padding: const EdgeInsets.symmetric(vertical: 14),
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                   ),
//                                   child: const Text(
//                                     "Proceed to Checkout",
//                                     style: TextStyle(color: Colors.white, fontSize: 16),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//       ),
//     );
//   }
// }
