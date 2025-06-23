import 'package:flutter/material.dart';
import 'package:svr/models/request/update_profile_request.dart';
import 'package:svr/models/response/update_profile_response.dart';
import 'package:svr/repositories/update_profile_repository.dart';
import 'package:svr/services/sharedpreferences_service.dart';

import 'dart:convert';

import '../constants/app_keys.dart';

class UpdateProfileController with ChangeNotifier {
  final UpdateProfileRepository _repo = UpdateProfileRepository();
  bool _isLoading = false;
  String? _errorMessage;
  UpdateProfileResponse? _response;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UpdateProfileResponse? get response => _response;

  // Call this method to update profile
  Future<bool> updateProfile(UpdateProfileRequest request) async {
    _setLoading(true);

    try {
      _response = await _repo.updateProfile(request);

      if (_response != null && _response!.status == true) {
        // Save updated user data in SharedPreferences
        final prefs = await SharedPreferencesService.getInstance();
        final userJson = jsonEncode(_response!.data);
        await prefs.setString(AppKeys.user, userJson);

        _errorMessage = null;
        _setLoading(false);
        return true;
      } else {
        _errorMessage = _response?.message ?? "Something went wrong";
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _errorMessage = "Unexpected error: ${e.toString()}";
      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clear() {
    _response = null;
    _errorMessage = null;
    notifyListeners();
  }
}
