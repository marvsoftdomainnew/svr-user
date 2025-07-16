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
//   double get totalAmount {
//     return widget.cartItems.fold(0.0, (sum, item) {
//       double price = double.tryParse(item.product.salePrice) ?? 0;
//       return sum + (price * item.quantity);
//     });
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

//     final requestData = {"total_amount": totalAmount, "items": items};

//     final success = await controller.placeOrder(requestData);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(controller.responseMessage)),
//     );

//     if (success) {
//       await productController.fetchProducts();
//       Navigator.pushNamedAndRemoveUntil(context, AppRoutes.dashboard, (route) => false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Provider.of<OrderPlaceController>(context);
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Billing Details"),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             children: [
//               const Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   "Order Summary",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: widget.cartItems.length,
//                   itemBuilder: (context, index) {
//                     final item = widget.cartItems[index];
//                     final price = double.tryParse(item.product.salePrice) ?? 0;
//                     final discount = double.tryParse(item.product.discount) ?? 0;
//                     final gst = double.tryParse(item.product.gst) ?? 0;

//                     final priceAfterDiscount = price - discount;
//                     final priceWithGst = priceAfterDiscount + (priceAfterDiscount * gst / 100);
//                     final subtotal = price * item.quantity;
//                     final totalAfterGstAndDiscount = priceWithGst * item.quantity;

//                     return Card(
//                       margin: const EdgeInsets.symmetric(vertical: 6),
//                       child: Padding(
//                         padding: const EdgeInsets.all(10),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               item.product.name,
//                               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                             ),
//                             const SizedBox(height: 4),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text("Unit: ${item.product.unit}"),
//                                 Text("Qty: ${item.quantity}"),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text("Sale Price: ₹${item.product.salePrice}"),
//                                 Text("Discount: ₹${item.product.discount}"),
//                                 Text("GST: ${item.product.gst}%"),
//                               ],
//                             ),
//                             const Divider(),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Text("Subtotal:", style: TextStyle(fontWeight: FontWeight.w500)),
//                                 Text("₹${subtotal.toStringAsFixed(2)}"),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Text("Total after Discount + GST:",
//                                     style: TextStyle(fontWeight: FontWeight.bold)),
//                                 Text(
//                                   "₹${totalAfterGstAndDiscount.toStringAsFixed(2)}",
//                                   style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               const Divider(thickness: 1.2),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "Total Amount",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     "₹${totalAmount.toStringAsFixed(2)}",
//                     style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: controller.isLoading ? null : _placeOrder,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: controller.isLoading
//                       ? const CircularProgressIndicator(color: Colors.white)
//                       : const Text(
//                           "Place Order",
//                           style: TextStyle(color: Colors.white, fontSize: 16),
//                         ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
