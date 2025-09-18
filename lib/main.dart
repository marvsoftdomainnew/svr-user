// import 'package:device_preview/device_preview.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:svr/roots/app_routes.dart';
// import 'package:svr/roots/route_generator.dart';
// import 'package:svr/services/sharedpreferences_service.dart';
// import 'package:svr/utils/helpers/system_ui_helpers.dart';
// import 'package:svr/utils/thems/app_theme.dart';
// import 'package:svr/viewmodels/add_to_cart_provider.dart';
// import 'package:svr/viewmodels/app_state_provider.dart';
// import 'package:svr/viewmodels/book_services_controller.dart';
// import 'package:svr/viewmodels/booked_service_list_provider.dart';
// import 'package:svr/viewmodels/cancel_order_controller.dart';
// import 'package:svr/viewmodels/cancel_service_controller.dart';
// import 'package:svr/viewmodels/cart_item_list_controller.dart';
// import 'package:svr/viewmodels/login_or_signup_viewmodel.dart';
// import 'package:svr/viewmodels/order_list_provider.dart';
// import 'package:svr/viewmodels/otp_verify_viewmodel.dart';
// import 'package:svr/viewmodels/payment_controller.dart';
// import 'package:svr/viewmodels/place_order_controller.dart';
// import 'package:svr/viewmodels/product_controller.dart';
// import 'package:svr/viewmodels/remove_cart_item_provider.dart';
// import 'package:svr/viewmodels/services_controller.dart';
// import 'package:svr/viewmodels/update_quantity_controller.dart';
// import 'package:svr/viewmodels/update_profile_controller.dart';
// import 'package:svr/viewmodels/user_profile_controller.dart';
// import 'package:svr/viewmodels/verify_product_payment_provider.dart';
// import 'package:svr/viewmodels/verify_service_payment_provider.dart';
// import 'package:svr/views/profile/profile_screen.dart';
// import 'Constants/app_keys.dart';
// import 'viewmodels/servicebooking_verify_payment_controller.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   setSystemUI();
//   final prefsService = await SharedPreferencesService.getInstance();

//   // final onboardingComplete =
//   //     prefsService.getBool(AppKeys.onboardingComplete) ?? false;
//   // final isLoggedIn = prefsService.getBool(AppKeys.isLoggedIn) ?? false;

//   // final isProfileComplete =
//   //     prefsService.getBool(AppKeys.isProfileComplete) ?? false;

//   // final initialRoute =
//   //     onboardingComplete
//   //         ? (isLoggedIn
//   //             ? (isProfileComplete
//   //                 ? AppRoutes.dashboard
//   //                 : AppRoutes.editprofile)
//   //             : AppRoutes.login)
//   //         : AppRoutes.onboarding;
//   print(
//     "isProfileComplete: ${prefsService.getBool(AppKeys.isProfileComplete)}",
//   );

//   final appStateProvider = await AppStateProvider.create();

//   runApp(
//     MultiProvider(
//       providers: [
//         Provider<SharedPreferencesService>.value(value: prefsService),
//         ChangeNotifierProvider<AppStateProvider>.value(value: appStateProvider),
//         ChangeNotifierProvider<LoginOrSignupViewModel>(
//           create: (_) => LoginOrSignupViewModel(),
//         ),
//         ChangeNotifierProvider(
//           create: (_) => ProfileProvider()..fetchProfile(),
//           child: const ProfileScreen(),
//         ),
//         ChangeNotifierProvider(create: (_) => UpdateProfileController()),
//         ChangeNotifierProvider(create: (_) => ProductProvider()),
//         ChangeNotifierProvider(create: (_) => ServicesProvider()),
//         ChangeNotifierProvider(create: (_) => ServicesBookingProvider()),
//         ChangeNotifierProvider(create: (_) => AddToCartController()),
//         ChangeNotifierProvider(create: (_) => CartItemController()),
//         ChangeNotifierProvider(create: (_) => OrderListProvider()),
//         ChangeNotifierProvider(create: (_) => RemoveCartItemController()),
//         ChangeNotifierProvider(create: (_) => UpdateCartQuantityController()),
//         ChangeNotifierProvider(create: (_) => PlaceOrderController()),
//         ChangeNotifierProvider(create: (_) => BookedServiceListProvider()),
//         ChangeNotifierProvider(create: (_) => CancelServiceController()),
//         ChangeNotifierProvider(create: (_) => CancelOrderController()),
//         ChangeNotifierProvider(create: (_) => PaymentProvider()),
//         ChangeNotifierProvider(create: (context) => VerifyOtpViewModel()),
//         ChangeNotifierProvider(create: (_) => VerifyProductPaymentProvider()),
//         ChangeNotifierProvider(create: (_) => VerifyServicePaymentProvider()),
//       ],
//       child: MyApp(initialRoute: initialRoute),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   final String initialRoute;

//   const MyApp({super.key, required this.initialRoute});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AppStateProvider>(
//       builder: (context, appState, _) {
//         return MaterialApp(
//           builder: DevicePreview.appBuilder,
//           useInheritedMediaQuery: true,
//           debugShowCheckedModeBanner: false,
//           title: 'SVR',
//           theme: AppTheme.lightTheme,
//           darkTheme: AppTheme.lightTheme,
//           themeMode: appState.themeMode,
//           initialRoute: initialRoute,
//           onGenerateRoute: RouteGenerator.generateRoute,
//         );
//       },
//     );
//   }
// }





import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/roots/route_generator.dart';
import 'package:svr/services/sharedpreferences_service.dart';
import 'package:svr/utils/helpers/system_ui_helpers.dart';
import 'package:svr/utils/thems/app_theme.dart';
import 'package:svr/viewmodels/add_to_cart_provider.dart';
import 'package:svr/viewmodels/app_state_provider.dart';
import 'package:svr/viewmodels/book_services_controller.dart';
import 'package:svr/viewmodels/booked_service_list_provider.dart';
import 'package:svr/viewmodels/cancel_order_controller.dart';
import 'package:svr/viewmodels/cancel_service_controller.dart';
import 'package:svr/viewmodels/cart_item_list_controller.dart';
import 'package:svr/viewmodels/login_or_signup_viewmodel.dart';
import 'package:svr/viewmodels/order_list_provider.dart';
import 'package:svr/viewmodels/otp_verify_viewmodel.dart';
import 'package:svr/viewmodels/payment_controller.dart';
import 'package:svr/viewmodels/place_order_controller.dart';
import 'package:svr/viewmodels/product_controller.dart';
import 'package:svr/viewmodels/remove_cart_item_provider.dart';
import 'package:svr/viewmodels/services_controller.dart';
import 'package:svr/viewmodels/update_quantity_controller.dart';
import 'package:svr/viewmodels/update_profile_controller.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';
import 'package:svr/viewmodels/verify_product_payment_provider.dart';
import 'package:svr/viewmodels/verify_service_payment_provider.dart';
import 'package:svr/views/profile/profile_screen.dart';
import 'viewmodels/servicebooking_verify_payment_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setSystemUI();

  final prefsService = await SharedPreferencesService.getInstance();
  final appStateProvider = await AppStateProvider.create();

  runApp(
    MultiProvider(
      providers: [
        Provider<SharedPreferencesService>.value(value: prefsService),
        ChangeNotifierProvider<AppStateProvider>.value(value: appStateProvider),
        ChangeNotifierProvider<LoginOrSignupViewModel>(
          create: (_) => LoginOrSignupViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileProvider()..fetchProfile(),
          child: const ProfileScreen(),
        ),
        ChangeNotifierProvider(create: (_) => UpdateProfileController()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => ServicesProvider()),
        ChangeNotifierProvider(create: (_) => ServicesBookingProvider()),
        ChangeNotifierProvider(create: (_) => AddToCartController()),
        ChangeNotifierProvider(create: (_) => CartItemController()),
        ChangeNotifierProvider(create: (_) => OrderListProvider()),
        ChangeNotifierProvider(create: (_) => RemoveCartItemController()),
        ChangeNotifierProvider(create: (_) => UpdateCartQuantityController()),
        ChangeNotifierProvider(create: (_) => PlaceOrderController()),
        ChangeNotifierProvider(create: (_) => BookedServiceListProvider()),
        ChangeNotifierProvider(create: (_) => CancelServiceController()),
        ChangeNotifierProvider(create: (_) => CancelOrderController()),
        ChangeNotifierProvider(create: (_) => PaymentProvider()),
        ChangeNotifierProvider(create: (context) => VerifyOtpViewModel()),
        ChangeNotifierProvider(create: (_) => VerifyProductPaymentProvider()),
        ChangeNotifierProvider(create: (_) => VerifyServicePaymentProvider()),
      ],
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
          builder: DevicePreview.appBuilder,
          useInheritedMediaQuery: true,
          debugShowCheckedModeBanner: false,
          title: 'SVR',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.lightTheme,
          themeMode: appState.themeMode,
          initialRoute: AppRoutes.splash, // ✅ Always start from splash
          onGenerateRoute: RouteGenerator.generateRoute,
        );
      },
    );
  }
}
