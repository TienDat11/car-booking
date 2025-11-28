import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Utility để mở Dialer - DÙNG CHO MỌI NƠI!
class DialerUtils {
  /// Mở dialer với số điện thoại
  /// [phoneNumber]: '+84123456789' hoặc '0123456789'
  /// [context]: Để show error snackbar
  static Future<void> openDialer({
    required BuildContext context,
    required String phoneNumber,
    String? errorMessage,
  }) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    try {
      // Thử mở external app
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        _showError(context, errorMessage ?? 'Không thể mở ứng dụng gọi điện.');
      }
    } catch (e) {
      _showError(context, 'Lỗi khi gọi: ${e.toString()}');
    }
  }

  /// Show error snackbar (PRIVATE)
  static void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Version KHÔNG CẦN CONTEXT (cho non-UI)
  static Future<bool> openDialerSilent(String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      print('Dialer error: $e');
      return false;
    }
  }
}
