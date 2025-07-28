import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:svr/services/sharedpreferences_service.dart';
import '../models/response/loginorsignup_response.dart';
import '../repositories/login_or_signup_repository.dart';
import '../services/network_exceptions.dart';
import '../constants/app_keys.dart';

class LoginOrSignupViewModel extends ChangeNotifier {
  final LoginOrSignupRepository _authRepository = LoginOrSignupRepository();
  late SharedPreferencesService preferencesService;

  bool _isLoading = false;
  String _errorMessage = "";
  LoginorsignupResponse? _response;
  //
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  LoginorsignupResponse? get response => _response;

  LoginOrSignupViewModel() {
    _initializePreferencesService();
  }
  Future<void> _initializePreferencesService() async {
    preferencesService = await SharedPreferencesService.getInstance();
  }

  // Login method
  Future<void> login(String mobile) async {
    _setLoading(true);

    try {
      _response = await _authRepository.login(mobile);
      _errorMessage = "";
      debugPrint("✅ Raw status: ${_response?.status}");
      debugPrint("✅ Raw statusCode: ${_response?.statusCode}");
      debugPrint("✅ Raw message: ${_response?.message}");
      if (_response != null &&
          _response!.status == true &&
          _response!.statusCode == 200) {
        _errorMessage = "";
        await preferencesService.setBool(AppKeys.isLoggedIn, true);
        await preferencesService.setString(
          AppKeys.token,
          _response?.data?.token ?? '',
        );
        // Save user data as JSON string
        final userJson = jsonEncode(_response?.data?.user);
        await preferencesService.setString(AppKeys.user, userJson);

        bool isProfileComplete = _response?.data?.user?.isProfileComplete == 1;
        await preferencesService.setBool(
          AppKeys.isProfileComplete,
          isProfileComplete,
        );
      } else {
        final message = _response?.message.trim();
        _errorMessage =
            (message != null && message.isNotEmpty)
                ? message
                : "Something went wrong";

        debugPrint("🔴 Login failed. API message: ${message ?? 'No message'}");
        debugPrint("⚠️ Set errorMessage: $_errorMessage");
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
