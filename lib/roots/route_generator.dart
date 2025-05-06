import 'package:flutter/material.dart';
import 'package:svr/views/otp_verification.dart';
import '../views/dashboard/dashboard_screen.dart';
import '../views/login_screen.dart';
import '../views/onboarding/onboarding_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return _buildPageRoute(LoginScreen(), settings);
      case AppRoutes.dashboard:
        return _buildPageRoute(DashboardScreen(), settings);
      case AppRoutes.onboarding:
        return _buildPageRoute(OnboardingScreen(), settings);
      // case AppRoutes.otpVerification:
      //   return _buildPageRoute(OtpVerification(phoneNumber: "04967944664675"), settings);
      default:
        return _buildPageRoute(LoginScreen(), settings);
    }
  }

  static PageRouteBuilder _buildPageRoute(Widget screen, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Right to left
        const end = Offset.zero;
        const curve = Curves.ease;

        final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
