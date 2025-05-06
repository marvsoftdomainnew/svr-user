import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/utils/thems/app_theme.dart';
import 'package:svr/viewmodels/app_state_provider.dart';
import 'package:svr/views/dashboard_screen.dart';
import 'package:svr/views/onboarding/onboarding_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppStateProvider(),
      child: Consumer<AppStateProvider>(
        builder: (context, appState, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'SVR',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: appState.themeMode,
            home: appState.isFirstLaunch
                ? OnboardingScreen()
                : DashboardScreen(),
          );
        },
      ),
    );
  }
}