import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart'; // 👈 Add this line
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
import 'package:svr/viewmodels/internet_controller.dart';
import 'package:svr/viewmodels/login_or_signup_viewmodel.dart';
import 'package:svr/viewmodels/order_list_provider.dart';
import 'package:svr/viewmodels/otp_verify_viewmodel.dart';
import 'package:svr/viewmodels/payment_controller.dart';
import 'package:svr/viewmodels/place_order_controller.dart';
import 'package:svr/viewmodels/product_controller.dart';
import 'package:svr/viewmodels/product_details_controller.dart';
import 'package:svr/viewmodels/remove_cart_item_provider.dart';
import 'package:svr/viewmodels/services_controller.dart';
import 'package:svr/viewmodels/update_quantity_controller.dart';
import 'package:svr/viewmodels/update_profile_controller.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';
import 'package:svr/viewmodels/verify_product_payment_provider.dart';
import 'package:svr/viewmodels/verify_service_payment_provider.dart';
import 'package:svr/viewmodels/warrenty_claim_controller.dart';
import 'package:svr/views/profile/profile_screen.dart';
import 'viewmodels/free_service_balance_controller.dart';
import 'viewmodels/redeem_freeservice_controller.dart';
import 'viewmodels/warrenty_provider.dart';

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
        ChangeNotifierProvider(create: (_) => LoginOrSignupViewModel()),
        ChangeNotifierProvider(
          create: (_) => ProfileProvider()..fetchProfile(),
          child: const ProfileScreen(),
        ),
        ChangeNotifierProvider(create: (_) => UpdateProfileController()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => ProductDetailsController()),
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
        ChangeNotifierProvider(create: (_) => VerifyOtpViewModel()),
        ChangeNotifierProvider(create: (_) => VerifyProductPaymentProvider()),
        ChangeNotifierProvider(create: (_) => VerifyServicePaymentProvider()),
        ChangeNotifierProvider(create: (_) => InternetProvider()),
        ChangeNotifierProvider(create: (_) => WarrantyProvider()),
        ChangeNotifierProvider(create:  (_) => WarrentyClaimController()),
        ChangeNotifierProvider(create: (_) => FreeServiceBalanceController()),
        ChangeNotifierProvider(create: (_) => RedeemFreeServiceController()),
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
        return Sizer( // 👈 Wrap MaterialApp inside Sizer
          builder: (context, orientation, deviceType) {
            return MaterialApp(
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              title: 'SVR',
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.lightTheme,
              themeMode: appState.themeMode,
              initialRoute: AppRoutes.splash,
              onGenerateRoute: RouteGenerator.generateRoute,
            );
          },
        );
      },
    );
  }
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AppStateProvider>(
//       builder: (context, appState, _) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           title: 'SVR',
//           theme: AppTheme.lightTheme,
//           darkTheme: AppTheme.lightTheme,
//           themeMode: appState.themeMode,
//           initialRoute: AppRoutes.splash,
//           onGenerateRoute: RouteGenerator.generateRoute,
//         );
//       },
//     );
//   }
// }
