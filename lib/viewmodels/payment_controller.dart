// import 'package:flutter/material.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';

// class PaymentProvider with ChangeNotifier {
//   late Razorpay _razorpay;
//   final BuildContext context;

//   PaymentProvider(this.context) {
//     _razorpay = Razorpay();
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//   }

//   late VoidCallback _onSuccess;
//   late VoidCallback _onFailure;

//   void openCheckout({
//     required double amount,
//     required String name,
//     required String contact,
//     required String email,
//     required VoidCallback onPaymentSuccess,
//     required VoidCallback onPaymentFailure, 
//     // required String orderId,
//   }) {
//     var options = {
//       'key': 'rzp_test_abxlaqxeELQipK', 
//       'amount': (amount * 100).toInt(), 
//       'name': name,
//       'description': 'Order Payment',
//       // 'order_id': orderId, 
//       'prefill': {'contact': contact, 'email': email},
//       'external': {
//         'wallets': ['paytm'],
//       },
//     };

//     _onSuccess = onPaymentSuccess;
//     _onFailure = onPaymentFailure;

//     try {
//       _razorpay.open(options);
//     } catch (e) {
//       debugPrint('Razorpay open error: $e');
//     }
//   }

//   void _handlePaymentSuccess(PaymentSuccessResponse response) {  
//     debugPrint("Payment success: ${response.paymentId}");
//     _onSuccess();
//   }

//   void _handlePaymentError(PaymentFailureResponse response) {
//     debugPrint("Payment failed: ${response.message}");
//     _onFailure();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Payment failed: ${response.message}")),
//     );
//   }

//   void _handleExternalWallet(ExternalWalletResponse response) {
//     debugPrint("External wallet selected: ${response.walletName}");
//   }

//   void disposeRazorpay() {
//     _razorpay.clear();
//   }
// }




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

  late VoidCallback _onSuccess;
  late VoidCallback _onFailure;

  void openCheckout({
    required double amount,
    required String name,
    required String contact,
    required String email,
    required String razorpayKey,   // ✅ API se aayega
    required String orderId,       // ✅ API se aayega
    required VoidCallback onPaymentSuccess,
    required VoidCallback onPaymentFailure,
  }) {
    var options = {
      'key': razorpayKey, // ✅ dynamic key
      'amount': (amount * 100).toInt(),
      'name': name,
      'description': 'Order Payment',
      'order_id': orderId, // ✅ backend generated order id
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
      debugPrint('Razorpay open error: $e');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint("Payment success: ${response.paymentId}");
    _onSuccess();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint("Payment failed: ${response.message}");
    _onFailure();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Payment failed: ${response.message}")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint("External wallet selected: ${response.walletName}");
  }

  void disposeRazorpay() {
    _razorpay.clear();
  }
}
