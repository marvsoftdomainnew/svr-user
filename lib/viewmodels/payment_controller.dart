import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:svr/repositories/place_order_repo.dart';
import '../models/response/place_order_response.dart';

class PaymentProvider with ChangeNotifier {
  late Razorpay _razorpay;
  final BuildContext context;
  final OrderPlaceRepo orderRepo;

  PaymentProvider(this.context, this.orderRepo) {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  late VoidCallback _onSuccess;
  late VoidCallback _onFailure;

  /// 🔹 Pay via backend (fetch key + orderId)
  Future<void> payFromBackend({
    required Map<String, dynamic> orderRequest,
    required String name,
    required String contact,
    required String email,
    required VoidCallback onPaymentSuccess,
    required VoidCallback onPaymentFailure,
  }) async {
    try {
      final OrderPlacedResponse orderResponse = await orderRepo.placeOrder(
        request: orderRequest,
      );

      if (orderResponse.status && orderResponse.data != null) {
        String orderId = orderResponse.data!.order.id; 
        double amount = orderResponse.data!.order.amount; 
        String razorpayKey = orderResponse.data!.razorpayKey;

        openCheckout(
          amount: amount,
          name: name,
          contact: contact,
          email: email,
          razorpayKey: razorpayKey,
          orderId: orderId,
          onPaymentSuccess: onPaymentSuccess,
          onPaymentFailure: onPaymentFailure,
        );
      } else {
        Fluttertoast.showToast(msg: orderResponse.message);
        onPaymentFailure();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: $e");
      onPaymentFailure();
    }
  }

  void openCheckout({
    required double amount,
    required String name,
    required String contact,
    required String email,
    required String razorpayKey,
    required String orderId,
    required VoidCallback onPaymentSuccess,
    required VoidCallback onPaymentFailure,
  }) {
    if (orderId.isEmpty) {
      Fluttertoast.showToast(msg: "Order ID is missing!");
      return;
    }

    var options = {
      'key': "rzp_test_abxlaqxeELQipK",
      'amount': (amount * 100).toInt(),
      'name': name,
      'description': 'Order Payment',
      'order_id': "2425643654",
      'prefill': {'contact': contact, 'email': email},
      'external': {
        'wallets': ['paytm'],
      },
    };

    _onSuccess = onPaymentSuccess;
    _onFailure = onPaymentFailure;

    try {
      _razorpay.open(options);
    } catch (e) {
      Fluttertoast.showToast(msg: "Razorpay error: $e");
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    Fluttertoast.showToast(msg: "Payment success: ${response.paymentId}");
    _onSuccess();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(msg: "Payment failed: ${response.message}");
    _onFailure();
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(msg: "External wallet: ${response.walletName}");
  }

  void disposeRazorpay() {
    _razorpay.clear();
  }
}
