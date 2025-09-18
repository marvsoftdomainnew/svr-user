import 'package:flutter/material.dart';
import 'package:svr/views/auth/login_or_signup_screen.dart';
import 'package:svr/views/auth/otp_verification.dart';
import 'package:svr/views/dashboard/cart_screen.dart';
import 'package:svr/views/profile/profile_screen.dart';
import 'package:svr/views/services/service_screen.dart';
import '../views/dashboard/dashboard_screen.dart';
import '../views/onboarding/onboarding_screen.dart';
import '../views/onboarding/splash_screen.dart';
import '../views/profile/edit_profile_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return _buildPageRoute(LoginOrSignupScreen(), settings);
      case AppRoutes.splash:
        return _buildPageRoute(const SplashScreen(), settings);  
      case AppRoutes.dashboard:
        return _buildPageRoute(DashboardScreen(), settings);
      case AppRoutes.onboarding:
        return _buildPageRoute(OnboardingScreen(), settings);
      case AppRoutes.profile:
        return _buildPageRoute(ProfileScreen(), settings);
      case AppRoutes.editprofile:
        return _buildPageRoute(EditProfileScreen(), settings);
      case AppRoutes.otpVerification:
        final args = settings.arguments as Map<String, dynamic>?;
        final phoneNumber = args?['phoneNumber'] ?? '';
        final otp = args?['otp'] ?? '';
        return _buildPageRoute(OtpVerification(phoneNumber: phoneNumber, otp: otp,), settings);
      case AppRoutes.bookService:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildPageRoute(
          ServiceScreen(fromAddedButton: args?['fromAddedButton'] ?? false),
          settings,
        );
      case AppRoutes.cartscreen:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildPageRoute(
          CartScreen(fromAddedButton: args?['fromAddedButton'] ?? false),
          settings,
        );
      default:
        return _buildPageRoute(LoginOrSignupScreen(), settings);
    }
  }

  static PageRouteBuilder _buildPageRoute(
    Widget screen,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Right to left
        const end = Offset.zero;
        const curve = Curves.ease;

        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
