import 'dart:async';
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/core/utils/log_utils.dart';
import 'package:carbooking/data/data-source/chat_socket_ds.dart';
import 'package:carbooking/data/data-source/noti_socket_ds.dart';
import 'package:carbooking/data/data-source/trip_socket_ds.dart';
import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:carbooking/core/error/app_exception.dart';
import 'socket_token_provider.dart';

/// Quản lý kết nối Socket.IO với server, hỗ trợ token authentication
class SocketClient {
  final SocketTokenProvider tokenProvider;
  final NotificationSocketHandler notificationDs;
  final TripSocketDs tripHandler;
  final ChatSocketHandler chatHandler;

  // Biến để đếm số lượng instance
  static int _instanceCount = 0;

  SocketClient(this.notificationDs, this.tripHandler, this.chatHandler,
      this.tokenProvider) {
    _instanceCount++;
    debugPrint(
        '[SOCKET] SocketClient initialized with token provider. Instance count: $_instanceCount');
    _registerSocketEvents();
  }

  // URL từ RemoteConfig
  static final String baseUrl = RemoteConfig.kBaseURL;
  static const String path = '/socket.io';

  IO.Socket? _socket;

  // Biến để quản lý reconnect
  static const int _maxReconnectAttempts = 5;
  int _reconnectAttempts = 0;
  static const Duration _reconnectDelay = Duration(seconds: 5);

  // Stream cho lỗi
  final _error$ = StreamController<AppException>.broadcast();
  Stream<AppException> get error$ => _error$.stream;

  // Getter trạng thái kết nối
  bool get isConnected => _socket?.connected == true;
  String get getSocketId => _socket?.id ?? '';

  // Lưu các listener để attach lại khi reconnect
  final Map<String, List<void Function(dynamic)>> _pendingListeners = {};

  /// Đăng ký tất cả các sự kiện socket
  void _registerSocketEvents() {
    debugPrint('[SOCKET] Registering socket events');
    // Xóa các listener cũ trước khi đăng ký lại
    _pendingListeners.forEach((event, _) {
      _socket?.off(event);
      debugPrint('[SOCKET] Cleared old listeners for event: $event');
    });
    _pendingListeners.clear();
    debugPrint('[SOCKET] Cleared all pending listeners before re-registering');

    on('socket_error', (data) {
      String msg = 'UnknownError';
      if (data is Map && data['message'] is String) {
        msg = data['message'];
      }
      debugPrint('[SOCKET] Error received: $msg');
      if (!_error$.isClosed) {
        _error$.add(AppException(msg));
      } else {
        debugPrint('[SOCKET] Tried to add error after stream closed: $msg');
      }
      _error$.add(AppException(msg));
      if (msg.contains('Invalid token') || msg.contains('expired')) {
        debugPrint('[SOCKET] Auth failure detected, handling token refresh');
        _handleAuthFailure();
      }
    });

    // Đăng ký sự kiện từ các handler
    notificationDs.registerEvents(this);
    tripHandler.registerEvents(this);
    chatHandler.registerEvents(this);
  }

  /// Kết nối socket
  Future<void> connect() async {
    debugPrint('[SOCKET] Attempting to connect');
    if (isConnected) {
      debugPrint('[SOCKET] Already connected, skipping');
      return;
    }
    final token = await tokenProvider.getToken();
    if (token == null || token.isEmpty) {
      debugPrint('[SOCKET] No token found, cannot connect');
      _error$.add(const AppException('NoTokenFound'));
      return;
    }
    debugPrint('[SOCKET] Token retrieved: $token');

    final options = IO.OptionBuilder()
        .setTransports(['websocket'])
        .setPath(path)
        .disableAutoConnect()
        .enableForceNew()
        .setQuery({'token': token})
        .build();
    debugPrint('[SOCKET] Socket options created: $options');

    _socket?.dispose();
    debugPrint('[SOCKET] Previous socket disposed');
    _socket = IO.io(baseUrl, options);
    debugPrint('[SOCKET] New socket created with baseUrl: $baseUrl');

    // Đăng ký lại tất cả các sự kiện
    _registerSocketEvents();

    _socket!.connect();
    debugPrint('[SOCKET] Socket connect called');

    _socket!
      ..onConnect((e) {
        debugPrint(
            '[SOCKET] Connected successfully, socket ID: ${_socket!.id}');
        _reconnectAttempts = 0; // Reset số lần thử khi kết nối thành công
        debugPrint('[SOCKET] Reconnect attempts reset to 0');
        // Bỏ _attachPendingListeners();
      })
      ..onDisconnect((e) {
        debugPrint('[SOCKET] Disconnected: $e');
        if (_reconnectAttempts < _maxReconnectAttempts) {
          _reconnectAttempts++;
          debugPrint(
              '[SOCKET] Attempting to reconnect ($_reconnectAttempts/$_maxReconnectAttempts)');
          Future.delayed(_reconnectDelay, () {
            debugPrint('[SOCKET] Initiating reconnect after delay');
            connect();
          });
        } else {
          debugPrint(
              '[SOCKET] Max reconnect attempts ($_maxReconnectAttempts) reached, stopping');
          _error$.add(const AppException('MaxReconnectAttemptsReached'));
        }
      })
      ..onConnectError((e) {
        debugPrint('[SOCKET] Connect error: $e');
        _error$.add(const AppException('NoInternet'));
        if (_reconnectAttempts < _maxReconnectAttempts) {
          _reconnectAttempts++;
          debugPrint(
              '[SOCKET] Connect error, attempting to reconnect ($_reconnectAttempts/$_maxReconnectAttempts)');
          Future.delayed(_reconnectDelay, () {
            debugPrint('[SOCKET] Initiating reconnect after delay');
            connect();
          });
        } else {
          debugPrint(
              '[SOCKET] Max reconnect attempts ($_maxReconnectAttempts) reached, stopping');
          _error$.add(const AppException('MaxReconnectAttemptsReached'));
        }
      })
      ..onError((e) {
        debugPrint('[SOCKET] Unexpected error: $e');
        _error$.add(const AppException('UnexpectedError'));
      });
  }

  Future<void> _handleAuthFailure() async {
    debugPrint('[SOCKET] Handling auth failure');
    try {
      final newToken = await tokenProvider.refreshToken();
      debugPrint('[SOCKET] Refreshed token: $newToken');
      if (newToken != null && newToken.isNotEmpty) {
        debugPrint('[SOCKET] Reconnecting with new token');
        _reconnectAttempts = 0; // Reset số lần thử khi làm mới token
        await connect();
      } else {
        debugPrint('[SOCKET] No new token available');
        _error$.add(const AppException('NoTokenFound'));
      }
    } catch (e) {
      debugPrint('[SOCKET] Error during auth failure handling: $e');
      _error$.add(AppException('UnexpectedError'));
    }
  }

  Future<void> disconnect() async {
    debugPrint('[SOCKET] Disconnecting socket');
    if (_socket != null) {
      _socket!.emit('user_disconnect');
      debugPrint('[SOCKET] Emitted user_disconnect event');
      _socket!.disconnect();
      debugPrint('[SOCKET] Socket disconnected');
      _socket!.close();
      debugPrint('[SOCKET] Socket closed');
      _socket = null;
      debugPrint('[SOCKET] Socket set to null');
      _reconnectAttempts = 0; // Reset số lần thử khi ngắt kết nối chủ động
      debugPrint('[SOCKET] Reconnect attempts reset to 0');
    } else {
      debugPrint('[SOCKET] No socket to disconnect');
    }
  }

  Future<void> dispose() async {
    debugPrint('[SOCKET] Disposing socket client');
    await disconnect();
    _pendingListeners.clear();
    debugPrint('[SOCKET] Cleared pending listeners');
    _error$.close();
    debugPrint('[SOCKET] Error stream closed');
    notificationDs.dispose();
    tripHandler.dispose();
    chatHandler.dispose();
    _instanceCount--;
    debugPrint(
        '[SOCKET] SocketClient disposed. Instance count: $_instanceCount');
  }

  // Common
  void on(String event, void Function(dynamic) cb) {
    debugPrint('[SOCKET] Registering listener for event: $event');
    _pendingListeners.putIfAbsent(event, () => []).add(cb);
    debugPrint(
        '[SOCKET] Current listener count for $event: ${_pendingListeners[event]?.length}');
    _socket?.on(event, cb);
    debugPrint('[SOCKET] Listener registered for event: $event');
  }

  void off(String event, [void Function(dynamic)? cb]) {
    debugPrint('[SOCKET] Removing listener for event: $event');
    if (cb == null) {
      _pendingListeners[event]?.clear();
      _socket?.off(event);
      debugPrint('[SOCKET] All listeners removed for event: $event');
    } else {
      _pendingListeners[event]?.remove(cb);
      _socket?.off(event, cb);
      debugPrint('[SOCKET] Specific listener removed for event: $event');
    }
    debugPrint(
        '[SOCKET] Current listener count for $event: ${_pendingListeners[event]?.length ?? 0}');
  }

  void emit(String event, dynamic data) {
    debugPrint('[SOCKET] Emitting event: $event with data: $data');
    debugPrint(
        '[SOCKET] Current socket connected: $isConnected, socket ID: $getSocketId');
    if (isConnected) {
      _socket!.emit(event, data);
      debugPrint('[SOCKET] Event emitted successfully: $event');
    } else {
      debugPrint('[SOCKET] Cannot emit, socket not connected');
      _error$.add(const NetworkException('NotConnected'));
    }
  }
}
