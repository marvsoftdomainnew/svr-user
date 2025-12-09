import 'package:fluttertoast/fluttertoast.dart';
import 'package:svr/Constants/app_colors.dart';

class SnackbarUtil {
  static void showSuccess(String message, {String? title}) {
    Fluttertoast.showToast(
      msg: title != null && title.trim().isNotEmpty
          ? "$title\n$message"
          : message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.successGreen,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }

  static void showError(String message, {String? title}) {
    Fluttertoast.showToast(
      msg: title != null && title.trim().isNotEmpty
          ? "$title\n$message"
          : message, // ✔ Only message if title is empty
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.errorRed,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }
}
