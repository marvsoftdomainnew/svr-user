import 'package:flutter/material.dart';
import 'package:svr/models/response/services_response.dart';
import 'package:svr/repositories/services_repo.dart';

class ServicesProvider with ChangeNotifier {
  final ServicesRepo _servicesRepo = ServicesRepo();

  bool isLoading = false;
  List<Service> servicesList = [];
  String errorMessage = '';

  Future<void> fetchServices() async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    try {
      final response = await _servicesRepo.fetchServices();

      if (response.status && response.data.isNotEmpty) {
        servicesList = response.data;
      } else {
        errorMessage = response.message;
      }
    } catch (e) {
      errorMessage = 'No Service Found';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
