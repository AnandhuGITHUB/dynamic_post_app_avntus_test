import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/theme/app_palette.dart';

class AppToast {
  static void success(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: AppPalette.success,
      textColor: AppPalette.white,
    );
  }

  static void error(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: AppPalette.error,
      textColor: AppPalette.white,
    );
  }

  static void warning(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: AppPalette.warning,
      textColor: AppPalette.white,
    );
  }

  static void info(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: AppPalette.paleAzure,
      textColor: AppPalette.gunmetal,
    );
  }
}
