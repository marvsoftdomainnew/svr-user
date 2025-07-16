// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/Constants/app_colors.dart';
// import 'package:svr/models/response/cart_item_list_response.dart';
// import 'package:svr/roots/app_routes.dart';
// import 'package:svr/viewmodels/place_order_controller.dart';
// import 'package:svr/viewmodels/product_controller.dart';

// class BillingScreen extends StatefulWidget {
//   final List<CartItem> cartItems;

//   const BillingScreen({super.key, required this.cartItems});

//   @override
//   State<BillingScreen> createState() => _BillingScreenState();
// }

// class _BillingScreenState extends State<BillingScreen> {
//   String selectedAddress = "123, MG Road, Bangalore, Karnataka, 560001";

//   double get originalTotal {
//     return widget.cartItems.fold(0.0, (sum, item) {
//       double price = double.tryParse(item.product.salePrice) ?? 0;
//       return sum + (price * item.quantity);
//     });
//   }

//   double get totalDiscount {
//     return widget.cartItems.fold(0.0, (sum, item) {
//       double discount = double.tryParse(item.product.discount) ?? 0;
//       return sum + (discount * item.quantity);
//     });
//   }

//   double get totalAmount {
//     const double platformFee = 4.0;
//     return originalTotal - totalDiscount + platformFee;
//   }

//   Future<void> _placeOrder() async {
//     final controller = Provider.of<OrderPlaceController>(context, listen: false);
//     final productController = Provider.of<ProductProvider>(context, listen: false);

//     final items = widget.cartItems.map((item) {
//       return {
//         "product_id": item.product.id,
//         "quantity": item.quantity,
//         "price": item.product.salePrice,
//       };
//     }).toList();

//     final requestData = {
//       "total_amount": totalAmount.toStringAsFixed(2),
//       "address": selectedAddress,
//       "items": items
//     };

//     final success = await controller.placeOrder(requestData);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(controller.responseMessage)),
//     );

//     if (success) {
//       await productController.fetchProducts();
//       Navigator.pushNamedAndRemoveUntil(context, AppRoutes.dashboard, (route) => false);
//     }
//   }

//   void _changeAddress() {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Change Address"),
//         content: TextFormField(
//           initialValue: selectedAddress,
//           maxLines: 3,
//           onChanged: (val) => selectedAddress = val,
//         ),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {});
//               Navigator.pop(context);
//             },
//             child: const Text("Save"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Provider.of<OrderPlaceController>(context);
//     const platformFee = 4.0;
//     final savedAmount = totalDiscount - platformFee;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Cart"),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: Colors.white,
//         elevation: 20,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("₹${totalAmount.toStringAsFixed(0)}",
//                       style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                   Text("₹${originalTotal.toStringAsFixed(0)}",
//                       style: const TextStyle(
//                         fontSize: 12,
//                         decoration: TextDecoration.lineThrough,
//                         color: Colors.grey,
//                       )),
//                 ],
//               ),
//               ElevatedButton(
//                 onPressed: controller.isLoading ? null : _placeOrder,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.amber[700],
//                   padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                 ),
//                 child: controller.isLoading
//                     ? const CircularProgressIndicator(color: Colors.white)
//                     : const Text("Place Order", style: TextStyle(color: Colors.black)),
//               ),
//             ],
//           ),
//         ),
//       ),
//       body: SafeArea(
//         child: ListView(
//           padding: const EdgeInsets.all(12),
//           children: [
//             // ✅ Address
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.location_on, color: Colors.redAccent),
//                 title: const Text("Deliver to"),
//                 subtitle: Text(selectedAddress),
//                 trailing: TextButton(onPressed: _changeAddress, child: const Text("Change")),
//               ),
//             ),
//             const SizedBox(height: 10),

//             // ✅ Cart Items
//             ...widget.cartItems.map((item) {
//               final price = double.tryParse(item.product.salePrice) ?? 0;
//               final discount = double.tryParse(item.product.discount) ?? 0;
//               final offerPrice = price - discount;

//               return Card(
//                 margin: const EdgeInsets.only(bottom: 10),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         height: 80,
//                         width: 80,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: Colors.grey[200],
//                           image: DecorationImage(
//                             image: NetworkImage(item.product.imageUrl ?? ''),
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(item.product.name,
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: const TextStyle(fontWeight: FontWeight.bold)),
//                             const SizedBox(height: 4),
//                             Row(
//                               children: const [
//                                 Icon(Icons.star, size: 16, color: Colors.green),
//                                 Text(" 4.2  ", style: TextStyle(color: Colors.green)),
//                                 Text("Assured", style: TextStyle(color: Colors.blueAccent)),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Row(
//                               children: [
//                                 Text("₹${price.toStringAsFixed(0)}",
//                                     style: const TextStyle(
//                                         decoration: TextDecoration.lineThrough, color: Colors.grey)),
//                                 const SizedBox(width: 6),
//                                 Text("₹${offerPrice.toStringAsFixed(0)}",
//                                     style: const TextStyle(
//                                         color: Colors.black, fontWeight: FontWeight.bold)),
//                                 const SizedBox(width: 6),
//                                 Text("↓ ${(discount / price * 100).toStringAsFixed(0)}%",
//                                     style: const TextStyle(color: Colors.green)),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Text("Delivery by Jul 26, Sat",
//                                 style: TextStyle(fontSize: 12, color: Colors.grey[700])),
//                             const SizedBox(height: 8),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 DropdownButton<int>(
//                                   value: item.quantity,
//                                   items: List.generate(10, (index) {
//                                     int value = index + 1;
//                                     return DropdownMenuItem(value: value, child: Text("Qty: $value"));
//                                   }),
//                                   onChanged: (val) {
//                                     if (val != null) {
//                                       setState(() => item.quantity = val);
//                                     }
//                                   },
//                                 ),
//                                 Row(
//                                   children: [
//                                     IconButton(onPressed: () {}, icon: const Icon(Icons.delete_outline)),
//                                     IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
//                                   ],
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               );
//             }),

//             // ✅ Price Details
//             ExpansionTile(
//               title: const Text("Price Details", style: TextStyle(fontWeight: FontWeight.bold)),
//               children: [
//                 ListTile(
//                   dense: true,
//                   title: const Text("Price (items)"),
//                   trailing: Text("₹${originalTotal.toStringAsFixed(0)}"),
//                 ),
//                 ListTile(
//                   dense: true,
//                   title: const Text("Discount"),
//                   trailing: Text("- ₹${totalDiscount.toStringAsFixed(0)}",
//                       style: const TextStyle(color: Colors.green)),
//                 ),
//                 ListTile(
//                   dense: true,
//                   title: const Text("Total Amount", style: TextStyle(fontWeight: FontWeight.bold)),
//                   trailing: Text("₹${totalAmount.toStringAsFixed(0)}",
//                       style: const TextStyle(fontWeight: FontWeight.bold)),
//                 ),
//               ],
//             ),

//             // ✅ You Save Info
//             Container(
//               margin: const EdgeInsets.only(top: 8, bottom: 16),
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.green[50],
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Text(
//                 "✅ You’ll save ₹${savedAmount.toStringAsFixed(0)} on this order!",
//                 style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
