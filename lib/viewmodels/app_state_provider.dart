import 'package:flutter/material.dart';

import '../services/sharedpreferences_service.dart';

class AppStateProvider with ChangeNotifier {
  final SharedPreferencesService _prefsService;

  bool _isFirstLaunch = true;
  ThemeMode _themeMode = ThemeMode.system;

  bool get isFirstLaunch => _isFirstLaunch;
  ThemeMode get themeMode => _themeMode;

  AppStateProvider._(this._prefsService) {
    _loadFirstLaunch();                 
  }

  static Future<AppStateProvider> create() async {
    final prefsService = await SharedPreferencesService.getInstance();
    return AppStateProvider._(prefsService);
  }

  Future<void> _loadFirstLaunch() async {
    _isFirstLaunch = _prefsService.getBool('first_launch') ?? true;
    notifyListeners();
  }

  // Future<void> completeOnboarding() async {
  //   await _prefsService.setBool('first_launch', false);
  //   _isFirstLaunch = false;
  //   notifyListeners();
  // }

  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
