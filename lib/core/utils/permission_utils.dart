// Package imports:
import 'package:permission_handler/permission_handler.dart';

class PermissionManager {
  /// Xin các quyền cần thiết, không ép mở settings
  static Future<void> requestAllPermissions() async {
    // Xin location khi dùng app
    await Permission.locationWhenInUse.request();

    // Xin location chạy nền (Android yêu cầu đã cấp whenInUse trước)
    // await Permission.locationAlways.request();

    // Xin quyền thông báo (Android 13+ cần POST_NOTIFICATIONS)
    await Permission.notification.request();
  }
}
