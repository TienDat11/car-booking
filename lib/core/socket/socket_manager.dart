import 'dart:async';
import 'package:flutter/foundation.dart';
import 'socket_client.dart';
import 'package:carbooking/core/error/app_exception.dart';

/// SocketManager đơn giản - quản lý kết nối socket khi login/logout
/// Cung cấp truy cập SocketClient để sử dụng ở mọi nơi
class SocketManager {
  final SocketClient _client;

  SocketManager(this._client);

  /// Getter để truy cập SocketClient
  SocketClient get client => _client;

  /// Connect socket khi login thành công
  Future<void> connectSocket() async {
    if (_client.isConnected) {
      debugPrint('[SocketManager] Already connected, skipping');
      return;
    }

    try {
      await _client.connect();
      debugPrint('[SocketManager] Connected successfully on login');
    } catch (e) {
      debugPrint('[SocketManager] Failed to connect on login: $e');
      throw AppException('SocketConnectionFailed: $e'); // Ném lỗi cụ thể
    }
  }

  /// Disconnect socket khi logout
  Future<void> disconnectOnLogout() async {
    try {
      await _client.dispose();
      debugPrint('[SocketManager] Disconnected successfully on logout');
    } catch (e) {
      debugPrint('[SocketManager] Failed to disconnect on logout: $e');
      throw AppException('SocketDisconnectionFailed: $e'); // Ném lỗi cụ thể
    }
  }

  /// Check connection status
  bool get isConnected => _client.isConnected;

  /// Get socket ID
  String get socketId => _client.getSocketId;

  /// Lắng nghe lỗi từ SocketClient
  Stream<AppException> get errorStream => _client.error$;
}
