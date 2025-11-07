// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:svr/Constants/app_keys.dart';
// import '../../roots/app_routes.dart';
// import '../../constants/app_colors.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _setupAnimation();
//     _navigateBasedOnLogic();
//   }

//   void _setupAnimation() {
//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 1200),
//       vsync: this,
//     );
//     _fadeAnimation =
//         CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
//     _controller.forward();
//   }


//   Future<void> _navigateBasedOnLogic() async {
//     await Future.delayed(const Duration(seconds: 2));
//     final prefs = await SharedPreferences.getInstance();

//     final onboardingComplete = prefs.getBool(AppKeys.onboardingComplete) ?? false;
//     final isLoggedIn = prefs.getBool(AppKeys.isLoggedIn) ?? false;
//     final isProfileComplete = prefs.getBool(AppKeys.isProfileComplete) ?? false;

//     // Flow start
//     if (!onboardingComplete) {
//       Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
//       return;
//     }

//     // Onboarding done, check login
//     if (!isLoggedIn) {
//       Navigator.pushReplacementNamed(context, AppRoutes.login);
//       return;
//     }

//     // Logged in, check profile
//     if (isProfileComplete) {
//       Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
//     } else {
//       Navigator.pushReplacementNamed(context, AppRoutes.editprofile);
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               AppColors.lightPrimary,
//               AppColors.lightestPrimary,
//             ],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   height: 150,
//                   width: 150,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.15),
//                         blurRadius: 20,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Image.asset(
//                       'lib/assets/images/svrlogo.png',
//                       fit: BoxFit.contain,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//                 const Text(
//                   "SVR",
//                   style: TextStyle(
//                     fontSize: 26,
//                     fontWeight: FontWeight.bold,
//                     color: AppColors.darkprimary,
//                     letterSpacing: 1.2,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:svr/Constants/app_keys.dart';
import 'package:svr/viewmodels/internet_controller.dart'; // 👈 add this
import '../../roots/app_routes.dart';
import '../../constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
    _handleNavigation();
  }

  void _setupAnimation() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  /// Waits for internet, then navigates based on saved state
  Future<void> _handleNavigation() async {
    final internet = Provider.of<InternetProvider>(context, listen: false);

    // ⏳ Wait until there’s an active internet connection
    await internet.waitForConnection();

    // Continue original splash delay
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();

    final onboardingComplete =
        prefs.getBool(AppKeys.onboardingComplete) ?? false;
    final isLoggedIn = prefs.getBool(AppKeys.isLoggedIn) ?? false;
    final isProfileComplete =
        prefs.getBool(AppKeys.isProfileComplete) ?? false;

    if (!onboardingComplete) {
      Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
      return;
    }

    if (!isLoggedIn) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
      return;
    }

    if (isProfileComplete) {
      Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.editprofile);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.lightPrimary,
              AppColors.lightestPrimary,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Image.asset(
                      'lib/assets/images/svrlogo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "SVR",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkprimary,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
