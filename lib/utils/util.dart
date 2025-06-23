import 'package:fluttertoast/fluttertoast.dart';
import 'package:svr/Constants/app_colors.dart';

class SnackbarUtil {
  static void showSuccess(String title, String message) {
    Fluttertoast.showToast(
      msg: "$title $message",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.successGreen,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }

  static void showError(String title, String message) {
    Fluttertoast.showToast(
      msg: "$title $message",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.errorRed,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }
}
