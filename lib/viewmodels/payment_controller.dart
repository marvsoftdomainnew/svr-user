// import 'dart:js_interop';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:fluttertoast/fluttertoast.dart';

typedef PaymentSuccessCallback =
    void Function(String paymentId, String orderId, String signature);

class PaymentProvider with ChangeNotifier {
  late Razorpay _razorpay;
  late PaymentSuccessCallback _onSuccess;
  late VoidCallback _onFailure;

  PaymentProvider() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void openCheckout({
    required double amount,
    required String name,
    required String contact,
    required String email,
    required String rzrpayOrderId,
    required String razorpayKey,
    required PaymentSuccessCallback onPaymentSuccess,
    required VoidCallback onPaymentFailure,
  }) {
    var options = {
      'key': razorpayKey,
      'amount': (amount * 100).toInt(),
      'name': name,
      'description': 'Order Payment',
      'order_id': rzrpayOrderId,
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
    _onSuccess(
      response.paymentId ?? "",
      response.orderId ?? "",
      response.signature ?? "",
    );
    debugPrint(response.orderId);
    debugPrint(response.paymentId);
    debugPrint(response.signature);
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
