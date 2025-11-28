import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherUtils {
  static Future<void> openDialer(String phoneNumber) async {
    // Lọc bỏ ký tự thừa, giữ lại số và dấu +
    final normalized = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: normalized);

    // Mở app gọi điện của hệ thống
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!ok) {
      // Tự xử lý khi không mở được (log/hiện dialog tuỳ bạn)
      debugPrint('Không mở được dialer với: $uri');
    }
  }
}
