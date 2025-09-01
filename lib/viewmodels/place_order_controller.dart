import 'package:flutter/material.dart';
import 'package:svr/models/response/place_order_response.dart';
import 'package:svr/repositories/place_order_repo.dart';

class OrderPlaceController extends ChangeNotifier {
  final OrderPlaceRepo _repo = OrderPlaceRepo();

  bool _isLoading = false;
  String _responseMessage = '';
  OrderPlacedResponse? _orderResponse;

  bool get isLoading => _isLoading;
  String get responseMessage => _responseMessage;
  OrderPlacedResponse? get orderResponse => _orderResponse;

  //   /// 🔹 COD aur simple order place
  //   Future<bool> placeOrder(Map<String, dynamic> requestData) async {
  //     try {
  //       _isLoading = true;
  //       _responseMessage = '';
  //       notifyListeners();

  //       final response = await _repo.placeOrder(request: requestData);

  //       if (response.status) {
  //         _orderResponse = response;
  //         _responseMessage = response.message;
  //         return true;
  //       } else {
  //         _responseMessage = response.message;
  //         return false;
  //       }
  //     } catch (e) {
  //       _responseMessage = 'Something went wrong: $e';
  //       return false;
  //     } finally {
  //       _isLoading = false;
  //       notifyListeners();
  //     }
  //   }

  //   /// 🔹 Razorpay order create (repo se)
  //   Future<Map<String, dynamic>?> createRazorpayOrder({
  //     required String amount,
  //   }) async {
  //     try {
  //       _isLoading = true;
  //       _responseMessage = '';
  //       notifyListeners();

  //       final response = await _repo.createRazorpayOrder(amount: amount);

  //       if (response != null && response['status'] == true) {
  //         return {
  //           "orderId": response['orderId'],
  //           "razorpayKey": response['razorpayKey'],
  //         };
  //       } else {
  //         _responseMessage = response?['message'] ?? "Failed to create Razorpay order";
  //         return null;
  //       }
  //     } catch (e) {
  //       _responseMessage = "Something went wrong: $e";
  //       return null;
  //     } finally {
  //       _isLoading = false;
  //       notifyListeners();
  //     }
  //   }
  // }

  Future<dynamic> placeOrder(Map<String, dynamic> requestData) async {
    try {
      _isLoading = true;
      _responseMessage = '';
      notifyListeners();

      final response = await _repo.placeOrder(request: requestData);

      if (response.status) {
        _orderResponse = response;
        _responseMessage = response.message;

        // ✅ Online payment ke liye Razorpay data return karo
        if (requestData['payment_mode'] == "online") {
          final orderId = response.data?.order?.id;
          final razorpayKey = response.data?.razorpayKey;
          final amount = response.data?.order?.amount;

          return {
            "orderId": orderId,
            "razorpayKey": razorpayKey,
            "amount": amount,
          };
        }

        return true; // ✅ COD flow
      } else {
        _responseMessage = response.message;
        return false;
      }
    } catch (e) {
      _responseMessage = 'Something went wrong: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
