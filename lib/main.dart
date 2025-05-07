import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/roots/route_generator.dart';
import 'package:svr/utils/thems/app_theme.dart';
import 'package:svr/viewmodels/app_state_provider.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final appStateProvider = await AppStateProvider.create();
//
//   runApp(
//     ChangeNotifierProvider<AppStateProvider>.value(
//       value: appStateProvider,
//       child: const MyApp(),
//     ),
//   );
// }


// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AppStateProvider>(
//       builder: (context, appState, _) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           title: 'SVR',
//           theme: AppTheme.lightTheme,
//           darkTheme: AppTheme.darkTheme,
//           themeMode: appState.themeMode,
//           initialRoute: AppRoutes.onboarding,
//           onGenerateRoute: RouteGenerator.generateRoute,
//         );
//       },
//     );
//   }
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  final onboardingComplete = prefs.getBool('onboarding_complete') ?? false;
  final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

  final initialRoute = onboardingComplete
      ? (isLoggedIn ? AppRoutes.dashboard : AppRoutes.login)
      : AppRoutes.onboarding;

  final appStateProvider = await AppStateProvider.create();

  runApp(
    ChangeNotifierProvider<AppStateProvider>.value(
      value: appStateProvider,
      child: MyApp(initialRoute: initialRoute),
    ),
  );
}
class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SVR',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: appState.themeMode,
          initialRoute: initialRoute,
          onGenerateRoute: RouteGenerator.generateRoute,
        );
      },
    );
  }
}


