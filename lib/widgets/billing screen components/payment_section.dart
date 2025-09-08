import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/viewmodels/payment_controller.dart';
import 'package:svr/viewmodels/place_order_controller.dart';
import 'package:svr/viewmodels/product_controller.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';
import 'package:svr/viewmodels/verify_product_payment_provider.dart';
import 'package:svr/models/response/cart_item_list_response.dart';

import '../../viewmodels/book_services_controller.dart';
import '../../viewmodels/verify_service_payment_provider.dart'; // ✅ Service booking provider

class PaymentSection extends StatefulWidget {
  final double totalAmount;
  final double originalTotal;
  final List<CartItem> cartItems;
  final String? selectedAddress;
  final bool isServiceBooking;
  final dynamic serviceItem;

  const PaymentSection({
    super.key,
    required this.totalAmount,
    required this.originalTotal,
    required this.cartItems,
    required this.selectedAddress,
    required this.isServiceBooking,
    this.serviceItem,
  });

  @override
  State<PaymentSection> createState() => _PaymentSectionState();
}

class _PaymentSectionState extends State<PaymentSection> {
  String selectedMode = "cod"; // default COD

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔹 Payment Mode Selector
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              _paymentOption("Pay on Delivery", "cod"),
              _paymentOption("Online Payment", "online"),
            ],
          ),
        ),

        // 🔹 Bottom Button
        Container(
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
                  Text(
                    "₹${widget.totalAmount.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (!widget.isServiceBooking)
                    Text(
                      "₹${widget.originalTotal.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 12,
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      ),
                    ),
                ],
              ),
              ElevatedButton(
                onPressed: () => _handlePayment(context),
                child: Text(
                  selectedMode == "online" ? "Pay Now" : "Place Order",
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 🔹 Payment Mode Option Widget
  Widget _paymentOption(String label, String mode) {
    final bool isSelected = selectedMode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedMode = mode),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handlePayment(BuildContext context) async {
    final orderController = Provider.of<PlaceOrderController>(
      context,
      listen: false,
    );
    final paymentProvider = Provider.of<PaymentProvider>(
      context,
      listen: false,
    );
    final profile =
        Provider.of<ProfileProvider>(context, listen: false).profile;
    final verifyProductPaymentProvider =
        Provider.of<VerifyProductPaymentProvider>(context, listen: false);
    final productController = Provider.of<ProductProvider>(
      context,
      listen: false,
    );
    final serviceBookingProvider = Provider.of<ServicesBookingProvider>(
      context,
      listen: false,
    );

    if (widget.isServiceBooking) {
      if (selectedMode == "cod") {
        await serviceBookingProvider.bookService(
          serviceId: widget.serviceItem.service.id ?? "",
          description: widget.serviceItem.comment ?? "No description",
          payMode: widget.serviceItem.paymode,
        );

        if (serviceBookingProvider.bookingResponse != null) {
          Fluttertoast.showToast(
            msg: "Service booked successfully!",
            backgroundColor: Colors.green,
          );
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.dashboard,
            (route) => false,
          );
        } else {
          Fluttertoast.showToast(
            msg:
                serviceBookingProvider.errorMessage.isNotEmpty
                    ? serviceBookingProvider.errorMessage
                    : "Failed to book service",
            backgroundColor: Colors.red,
          );
        }
      } else {
        // final serviceOrderResponse = await serviceBookingProvider.bookService(
        //   serviceId: widget.serviceItem?.id ?? "",
        //   payMode: "online",
        //   description: widget.serviceItem?.description ?? "No description",
        // );

        await serviceBookingProvider.bookService(
          serviceId: widget.serviceItem.service.id ?? "",
          payMode: "online",
          description: widget.serviceItem.comment ?? "No description",
        );

        final bookingId = serviceBookingProvider.bookingResponse?.data?.service
            ?.serviceId;
        final rzrpayOrderId = serviceBookingProvider.bookingResponse?.data
            ?.service?.rzrpayOrderId;

        print("DEBUG: Booking API Response:");
        print("bookingId: $bookingId");
        print("rzrpayOrderId: $rzrpayOrderId");

        if (serviceBookingProvider.bookingResponse == null ||
            rzrpayOrderId == null) {
          Fluttertoast.showToast(
            msg: "Failed to create Razorpay service order",
            backgroundColor: Colors.red,
          );
          return;
        }

// ✅ Step 2: Open Razorpay Checkout
        paymentProvider.openCheckout(
          amount: widget.totalAmount,
          name: profile?.name ?? "SVR User",
          contact: profile?.mobile ?? "0000000000",
          email: profile?.email ?? "test@example.com",
          rzrpayOrderId: rzrpayOrderId,
          razorpayKey: "rzp_test_abxlaqxeELQipK",

          onPaymentSuccess: (paymentId, orderIdFromRzp, signature) async {
            print("DEBUG: Payment Success Callback:");
            print("paymentId: $paymentId");
            print("orderIdFromRzp: $orderIdFromRzp");
            print("signature: $signature");

            final verifyServicePaymentProvider =
            Provider.of<VerifyServicePaymentProvider>(context, listen: false);

            print("DEBUG: Sending verification request:");
            print("serviceId (bookingId): $bookingId");
            print("rzpOrderId: $orderIdFromRzp");
            print("rzpPaymentId: $paymentId");
            print("rzpSignature: $signature");
            print("amount: ${(widget.totalAmount * 100).toInt()}");

            final verified = await verifyServicePaymentProvider
                .verifyServicePayment(
              serviceId: bookingId ?? "",
              rzpOrderId: orderIdFromRzp,
              rzpPaymentId: paymentId,
              rzpSignature: signature,
              amount: (widget.totalAmount * 100).toInt().toString(),

            );

            print("DEBUG: Verification Result: $verified");

            if (verified) {
              Fluttertoast.showToast(
                msg: "Service booked & paid successfully!",
                backgroundColor: Colors.green,
              );
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.dashboard,
                    (route) => false,
              );
            } else {
              Fluttertoast.showToast(
                msg: "Payment verification failed",
                backgroundColor: Colors.red,
              );
            }
          },

          onPaymentFailure: () {
            Fluttertoast.showToast(
              msg: "Payment failed",
              backgroundColor: Colors.red,
            );
          },
        );
      }
    } else {
      // ✅ Normal Product Order Flow
      if (selectedMode == "cod") {
        final requestData = {
          "total_amount": widget.totalAmount.toStringAsFixed(2),
          "address": widget.selectedAddress ?? "",
          "items":
              widget.cartItems
                  .map(
                    (item) => {
                      "product_id": item.product.id,
                      "quantity": item.quantity,
                      "price": item.product.salePrice,
                    },
                  )
                  .toList(),
          "paymentMode": "cash",
        };

        final success = await orderController.placeOrder(requestData);
        Fluttertoast.showToast(
          msg: orderController.responseMessage,
          backgroundColor: success != null ? Colors.green : Colors.red,
        );

        if (success != null) {
          await productController.fetchProducts();
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.dashboard,
            (route) => false,
          );
        }
      } else {




        final orderResponse = await orderController.placeOrder({
          "total_amount": widget.totalAmount.toStringAsFixed(2),
          "address": widget.selectedAddress ?? "",
          "items":
              widget.cartItems
                  .map(
                    (item) => {
                      "product_id": item.product.id,
                      "quantity": item.quantity,
                      "price": item.product.salePrice,
                    },
                  )
                  .toList(),
          "paymentMode": "online",
        });
        final orderId = orderResponse?.data?.order.id;

        if (orderResponse == null || orderResponse.data?.razorpayKey == null) {
          Fluttertoast.showToast(
            msg: "Failed to create Razorpay order",
            backgroundColor: Colors.red,
          );
          return;
        }



        paymentProvider.openCheckout(
          amount: widget.totalAmount,
          name: profile?.name ?? "SVR User",
          contact: profile?.mobile ?? "0000000000",
          email: profile?.email ?? "test@example.com",
          rzrpayOrderId: orderResponse.data!.order.rzrpayOrderId,
          razorpayKey: orderResponse.data!.razorpayKey!,
          onPaymentSuccess: (paymentId, orderIdFromRzp, signature) async {
            final verified = await verifyProductPaymentProvider.verifyPayment(
              orderId: orderId ?? "", // yeh hamara DB wala orderId
              rzpOrderId: orderIdFromRzp, // ✅ Razorpay ka orderId
              rzpPaymentId: paymentId, // ✅ Razorpay ka paymentId
              rzpSignature: signature, // ✅ Razorpay ka signature
              amount: (widget.totalAmount * 100).toInt(),
            );

            if (verified) {
              final requestData = {
                "total_amount": widget.totalAmount.toStringAsFixed(2),
                "address": widget.selectedAddress ?? "",
                "items":
                    widget.cartItems
                        .map(
                          (item) => {
                            "product_id": item.product.id,
                            "quantity": item.quantity,
                            "price": item.product.salePrice,
                          },
                        )
                        .toList(),
                "paymentMode": "online",
                "payment_id": paymentId,
              };

              final success = await orderController.placeOrder(requestData);
              Fluttertoast.showToast(
                msg: orderController.responseMessage,
                backgroundColor: success != null ? Colors.green : Colors.red,
              );

              if (success != null) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.dashboard,
                  (route) => false,
                );
              }
            } else {
              Fluttertoast.showToast(
                msg: "Payment verification failed",
                backgroundColor: Colors.red,
              );
            }
          },
          onPaymentFailure: () {
            Fluttertoast.showToast(
              msg: "Payment failed",
              backgroundColor: Colors.red,
            );
          },
        );
      }
    }
  }
}
