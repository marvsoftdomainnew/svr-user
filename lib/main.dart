import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/roots/route_generator.dart';
import 'package:svr/utils/thems/app_theme.dart';
import 'package:svr/viewmodels/app_state_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appStateProvider = await AppStateProvider.create();

  runApp(
    ChangeNotifierProvider<AppStateProvider>.value(
      value: appStateProvider,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
          initialRoute: AppRoutes.login,
          onGenerateRoute: RouteGenerator.generateRoute,
        );
      },
    );
  }
}
