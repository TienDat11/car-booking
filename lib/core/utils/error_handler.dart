// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';

class ErrorHandler {
  static Future<void> showError(
    BuildContext context,
    Object error, {
    bool useRootNavigator = true,
  }) async {
    final String message =
        error is AppException ? error.message : error.toString();
    await AppDialog.showError(
      context,
      messageError: message,
      useRootNavigator: useRootNavigator,
    );
  }
}

extension ErrorDialogContextX on BuildContext {
  Future<void> showError(Object error, {bool useRootNavigator = true}) {
    return ErrorHandler.showError(this, error,
        useRootNavigator: useRootNavigator);
  }
}
