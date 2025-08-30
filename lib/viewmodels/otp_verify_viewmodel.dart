import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:svr/repositories/verify_otp_repo.dart';
import 'package:svr/services/sharedpreferences_service.dart';
import '../models/request/verify_otp_request.dart';
import '../models/response/verify_otp_response.dart';
import '../services/network_exceptions.dart';
import '../constants/app_keys.dart';

class VerifyOtpViewModel extends ChangeNotifier {
  final VerifyOtpRepository _verifyOtpRepository = VerifyOtpRepository();
  late SharedPreferencesService preferencesService;

  bool _isLoading = false;
  String _errorMessage = "";
  VerifyOtpResponse? _response;

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  VerifyOtpResponse? get response => _response;

  VerifyOtpViewModel() {
    _initializePreferencesService();
  }

  Future<void> _initializePreferencesService() async {
    preferencesService = await SharedPreferencesService.getInstance();
  }

  /// Verify OTP method
  Future<void> verifyOtp(String mobile, String otp) async {
    _setLoading(true);

    try {
      // prepare request
      final request = VerifyOtpRequest(mobile: mobile, otp: otp);

      // call repository
      _response = await _verifyOtpRepository.verifyOtp(request);

      debugPrint("✅ Raw status: ${_response?.status}");
      debugPrint("✅ Raw statusCode: ${_response?.statusCode}");
      debugPrint("✅ Raw message: ${_response?.message}");

      if (_response != null &&
          _response!.status == true &&
          _response!.statusCode == 200) {
        _errorMessage = "";

        // Save login state
        await preferencesService.setBool(AppKeys.isLoggedIn, true);

        // Save token
        await preferencesService.setString(
          AppKeys.token,
          _response?.data?.token ?? '',
        );

        // Save user JSON
        final userJson = jsonEncode(_response?.data?.user.toJson());
        await preferencesService.setString(AppKeys.user, userJson);

        // Save profile complete status
        bool isProfileComplete = _response?.data?.user.isProfileComplete == 1;
        await preferencesService.setBool(
          AppKeys.isProfileComplete,
          isProfileComplete,
        );

        debugPrint("✅ Token saved: ${_response?.data?.token}");
        debugPrint("✅ Profile Complete: $isProfileComplete");
      } else {
        final message = _response?.message.trim();
        if (message != null && message.isNotEmpty) {
          // yahan safe hai
          _errorMessage = message;
        } else {
          _errorMessage = "Something went wrong";
        }

        debugPrint("🔴 Verify OTP failed. API message: $message");
      }
    } catch (e) {
      if (e is DioError) {
        _errorMessage = NetworkExceptions.getErrorMessage(e);
      } else {
        _errorMessage = "Unexpected error: ${e.toString()}";
      }
    }

    _setLoading(false);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
