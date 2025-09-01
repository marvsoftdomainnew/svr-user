import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/viewmodels/payment_controller.dart';
import 'package:svr/viewmodels/place_order_controller.dart';
import 'package:svr/viewmodels/product_controller.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';
import 'package:svr/viewmodels/verify_payment_provider.dart';
import 'package:svr/models/response/cart_item_list_response.dart';

class BottomActionButton extends StatelessWidget {
  final String selectedPaymentMode;
  final double totalAmount;
  final double originalTotal;
  final List<CartItem> cartItems;
  final String? selectedAddress;
  final bool isServiceBooking;
  final dynamic serviceItem;

  const BottomActionButton({
    super.key,
    required this.selectedPaymentMode,
    required this.totalAmount,
    required this.originalTotal,
    required this.cartItems,
    required this.selectedAddress,
    required this.isServiceBooking,
    this.serviceItem,
  });

  @override
  Widget build(BuildContext context) {
    final orderController = Provider.of<OrderPlaceController>(context, listen: false);
    final paymentProvider = Provider.of<PaymentProvider>(context, listen: false);
    final profile = Provider.of<ProfileProvider>(context, listen: false).profile;
    final verifyProvider = Provider.of<RazorpayVerifyProvider>(context, listen: false);
    final productController = Provider.of<ProductProvider>(context, listen: false);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("₹${totalAmount.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              if (!isServiceBooking)
                Text("₹${originalTotal.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 12, decoration: TextDecoration.lineThrough, color: Colors.grey)),
            ],
          ),
          ElevatedButton(
            onPressed: () async {
              if (selectedPaymentMode == 'cod') {
                final requestData = {
                  "total_amount": totalAmount.toStringAsFixed(2),
                  "address": selectedAddress ?? "",
                  "items": cartItems
                      .map((item) => {
                            "product_id": item.product.id,
                            "quantity": item.quantity,
                            "price": item.product.salePrice,
                          })
                      .toList(),
                  "payment_mode": "cod",
                };
                final success = await orderController.placeOrder(requestData);
                Fluttertoast.showToast(
                  msg: orderController.responseMessage,
                  backgroundColor: success ? Colors.green : Colors.red,
                );
                if (success) {
                  await productController.fetchProducts();
                  Navigator.pushNamedAndRemoveUntil(context, AppRoutes.dashboard, (route) => false);
                }
              } else {
                final razorpayOrder = await orderController.placeOrder({
                  "total_amount": totalAmount.toStringAsFixed(2),
                  "address": selectedAddress ?? "",
                  "items": cartItems
                      .map((item) => {
                            "product_id": item.product.id,
                            "quantity": item.quantity,
                            "price": item.product.salePrice,
                          })
                      .toList(),
                  "payment_mode": "online",
                });

                if (razorpayOrder == null) {
                  Fluttertoast.showToast(msg: "Failed to create Razorpay order", backgroundColor: Colors.red);
                  return;
                }

                paymentProvider.openCheckout(
                  amount: totalAmount,
                  name: profile?.name ?? "SVR User",
                  contact: profile?.mobile ?? "0000000000",
                  email: profile?.email ?? "test@example.com",
                  orderId: razorpayOrder['orderId'],
                  razorpayKey: razorpayOrder['razorpayKey'],
                  onPaymentSuccess: () async {
                    final verified = await verifyProvider.verifyPayment(
                      rzpOrderId: razorpayOrder['orderId'],
                      rzpPaymentId: razorpayOrder['paymentId'],
                      rzpSignature: razorpayOrder['signature'],
                      amount: (totalAmount * 100).toInt(),
                    );
                    if (verified) {
                      final requestData = {
                        "total_amount": totalAmount.toStringAsFixed(2),
                        "address": selectedAddress ?? "",
                        "items": cartItems
                            .map((item) => {
                                  "product_id": item.product.id,
                                  "quantity": item.quantity,
                                  "price": item.product.salePrice,
                                })
                            .toList(),
                        "payment_mode": "online",
                        "payment_id": razorpayOrder['paymentId'],
                      };
                      final success = await orderController.placeOrder(requestData);
                      Fluttertoast.showToast(
                        msg: orderController.responseMessage,
                        backgroundColor: success ? Colors.green : Colors.red,
                      );
                      if (success) {
                        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.dashboard, (route) => false);
                      }
                    } else {
                      Fluttertoast.showToast(msg: "Payment verification failed", backgroundColor: Colors.red);
                    }
                  },
                  onPaymentFailure: () {
                    Fluttertoast.showToast(msg: "Payment failed", backgroundColor: Colors.red);
                  },
                );
              }
            },
            child: Text(selectedPaymentMode == 'online' ? "Pay Now" : "Place Order"),
          ),
        ],
      ),
    );
  }
}
