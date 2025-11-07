import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class InternetProvider extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();
  bool isConnected = true;
  bool showPopup = true; // 👈 same as before
  bool _isDialogVisible = false;

  InternetProvider() {
    _monitorInternetConnection();
  }

  void _monitorInternetConnection() async {
    await _checkConnection();

    _connectivity.onConnectivityChanged.listen((result) async {
      await _checkConnection();
    });
  }

  Future<void> waitForConnection() async {
    while (!isConnected) {
      await Future.delayed(const Duration(seconds: 1));
    }
  }

  Future<void> _checkConnection() async {
    final result = await _connectivity.checkConnectivity();

    if (result == ConnectivityResult.none || !(await _hasInternetAccess())) {
      if (isConnected) {
        isConnected = false;
        notifyListeners();
        if (showPopup) _showNoInternetDialog();
      }
    } else {
      if (!isConnected) {
        isConnected = true;
        notifyListeners();
        if (_isDialogVisible) {
          Navigator.of(_dialogContext!, rootNavigator: true).pop();
          _isDialogVisible = false;
          _dialogContext = null;
        }
      }
    }
  }

  /// Try to reach google.com to verify internet access
  Future<bool> _hasInternetAccess() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  BuildContext? _dialogContext;

  void _showNoInternetDialog() {
    if (_isDialogVisible) return;

    Future.delayed(const Duration(milliseconds: 200), () {
      if (_isDialogVisible) return;

      _isDialogVisible = true;
      showDialog(
        barrierDismissible: false,
        context: _navigatorKey.currentContext!,
        builder: (context) {
          _dialogContext = context;
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            contentPadding: EdgeInsets.all(16),
            title: Column(
              children: [
                Icon(Icons.wifi_off, color: AppColors.primary, size: 30),
                SizedBox(height: 12),
                Text(
                  'No Internet Connection',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Please check your network and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      icon: const Icon(Icons.wifi, color: Colors.blue),
                      label: const Text(
                        'Wi-Fi',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        AppSettings.openAppSettings(
                          type: AppSettingsType.wifi,
                        );
                      },
                    ),
                    TextButton.icon(
                      icon: const Icon(
                        Icons.network_cell,
                        color: Colors.orange,
                      ),
                      label: const Text(
                        'Internet',
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        AppSettings.openAppSettings(
                          type: AppSettingsType.dataRoaming,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    });
  }
}

/// Global navigator key for showing dialogs from provider
final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;
