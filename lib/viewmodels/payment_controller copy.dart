import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentProvider with ChangeNotifier {
  late Razorpay _razorpay;
  final BuildContext context;

  PaymentProvider(this.context) {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void Function(PaymentSuccessResponse)? _onSuccess;
  VoidCallback? _onFailure;

  void openCheckout({
    required double amount,
    required String name,
    required String contact,
    required String email,
    required String razorpayKey,
    required String orderId,
    required void Function(PaymentSuccessResponse) onPaymentSuccess,
    required VoidCallback onPaymentFailure,
  }) {
    var options = {
      'key': razorpayKey, // ✅ dynamic key use karo
      'amount': (amount * 100).toInt(), // paisa me convert
      'name': name,
      'description': 'Order Payment',
      'order_id': orderId,
      'prefill': {'contact': contact, 'email': email},
      'external': {
        'wallets': ['paytm'],
      },
    };

    _onSuccess = onPaymentSuccess;
    _onFailure = onPaymentFailure;

    try {
      debugPrint("Opening Razorpay with options: $options"); // debug ke liye
      _razorpay.open(options);
    } catch (e) {
      debugPrint('⚠️ Razorpay open error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Razorpay error: $e")),
      );
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint("✅ Payment success: ${response.paymentId}");
    if (_onSuccess != null) {
      _onSuccess!(response);
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint("❌ Payment failed: ${response.message}");
    if (_onFailure != null) {
      _onFailure!();
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Payment failed: ${response.message}")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint("💳 External wallet selected: ${response.walletName}");
  }

  @override
  void dispose() {
    _razorpay.clear(); // ✅ proper dispose
    super.dispose();
  }
}
