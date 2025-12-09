import 'package:flutter/material.dart';
import 'package:svr/models/response/warrenty_claim_response.dart';
import 'package:svr/repositories/warrenty_claim_repo.dart';

import '../models/request/warretny_claim_request.dart';

class WarrentyClaimController extends ChangeNotifier {
  final WarrentyClaimRepo _repo = WarrentyClaimRepo();

  bool isLoading = false;
  String responseMessage = '';
  WarrentyClaimData? claimData;
  Future<bool> claimWarrenty({
  required String warrantyId,
  required String orderId,
  required String productId,
  required String purchaseDate,
  required String claimDate,
  required String issueDescription,
}) async {
  try {
    isLoading = true;
    notifyListeners();

    final request = WarretnyClaimRequest(
      orderId: orderId,
      productId: productId,
      purchaseDate: purchaseDate,
      claimDate: claimDate,
      issueDescription: issueDescription,
    );

    final response = await _repo.calimWarrenty(
      warrantyId: warrantyId,
      request: request,
    );

    responseMessage = response.message;
    claimData = response.data;

    return response.status;
  } catch (e) {
    print("WarrentyClaimController Error: $e");
    responseMessage = "Failed to claim warranty.";
    return false;
  } finally {
    isLoading = false;
    notifyListeners();
  }
}

}
//   Future<bool> claimWarrenty(String warrantyId) async {
//     try {
//       isLoading = true;
//       notifyListeners();

//       // API CALL
//       final WarrentyClaimResponse response =
//           await _repo.calimWarrenty(warrantyId: warrantyId);

//       responseMessage = response.message;
//       claimData = response.data;

//       return response.status;
//     } catch (e) {
//       print("WarrentyClaimController Error: $e");
//       responseMessage = "Failed to claim warranty.";
//       return false;
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }
// }
