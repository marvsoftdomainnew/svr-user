import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:svr/Constants/app_keys.dart';
import 'package:svr/services/sharedpreferences_service.dart';
import '../constants/api_constants.dart';

class ApiService {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    ),
  )..interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Load token from SharedPreferences
        final prefs = await SharedPreferencesService.getInstance();
        final token = prefs.getString(AppKeys.token);

        // Log Request
        print("📤 REQUEST → ${options.method} ${options.uri}");
        print("🔸 Headers: ${options.headers}");
        print("🔸 Data: ${options.data}");

        // Add Bearer token if available
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
          print("🔐 Bearer Token attached   $token");
        }

        return handler.next(options);
      },

      onResponse: (response, handler) {
        print("✅ RESPONSE ← ${response.statusCode} ${response.requestOptions.uri}");
        print("📦 Response Data: ${response.data}");
        return handler.next(response);
      },

      onError: (DioError e, handler) {
        print("❌ ERROR ← ${e.response?.statusCode} ${e.requestOptions.uri}");
        print("🧯 Message: ${e.message}");
        print("📦 Error Data: ${e.response?.data}");
        return handler.next(e);
      },
    ),
  );
}
