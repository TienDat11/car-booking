// Package imports:
import 'dart:async';
import 'dart:convert';

import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/socket/socket_manager.dart';
import 'package:carbooking/core/utils/loading_utils.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/domain/usecases/auth/logout_usecase.dart';
import 'package:dio/dio.dart';

// Project imports:
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:logger/web.dart';

class ApiClient {
  late final Dio _dio;
  //config logger
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 3,
      lineLength: 100,
      colors: true,
      printEmojis: true,
      printTime: false,
    ),
  );
  bool _showingUnauthorizedDialog = false;

  ApiClient() {
    _dio = Dio();

    _dio
      ..options.baseUrl = RemoteConfig.kBaseURL
      ..options.headers = {}
      ..options.connectTimeout = const Duration(seconds: 30)
      ..options.receiveTimeout = const Duration(seconds: 30)
      ..options.responseType = ResponseType.json;

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final bool isRefreshCall =
            options.path.contains(ApiEndpoints.refreshToken);
        final token = di.get<StorageRepository>().getAccessToken();
        if (!isRefreshCall && token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        _logRequest(options);
        return handler.next(options);
      },
      onResponse: (response, handler) {
        _logResponse(response);
        handler.next(response);
      },
      onError: (DioException error, handler) async {
        _logError(error);

        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        // ============================
        // 1) HANDLE USERDEVICE NOT AUTHORIZED + INVALID SIGNATURE
        // ============================
        if (statusCode == 401 &&
            data is Map &&
            (data['message'] == 'UserDeviceNotAuthorized' ||
                data['message'] == 'Invalid signature')) {
          if (!_showingUnauthorizedDialog) {
            _showingUnauthorizedDialog = true;

            scheduleMicrotask(() async {
              LoadingUtils.hideAll();

              final router = di.get<AppRouter>();
              final context = router.navigatorKey.currentContext;

              if (context != null) {
                final msg = data['message'] == 'UserDeviceNotAuthorized'
                    ? "Tài khoản của bạn đã đăng nhập trên thiết bị khác."
                    : "Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.";

                await AppDialog.showError(
                  context,
                  useRootNavigator: true,
                  messageError: msg,
                );

                final logoutUsecase = di.get<LogoutUsecase>();
                await logoutUsecase();

                await router.replaceAll([const WelcomeRoute()]);
              }

              _showingUnauthorizedDialog = false;
            });
          }

          return;
        }

        // ============================
        // 2) HANDLE REFRESH TOKEN
        // ============================
        if (_shouldTryRefresh(error)) {
          final bool refreshed = await _tryRefreshToken();
          if (refreshed) {
            try {
              final RequestOptions requestOptions = error.requestOptions;
              requestOptions.extra['__retried'] = true;
              final Response<dynamic> retryResponse =
                  await _dio.fetch<dynamic>(requestOptions);
              return handler.resolve(retryResponse);
            } on DioException catch (e) {
              _logError(e);
            }
          }
        }
        handler.next(error);
      },
    ));
  }

  //request
  void _logRequest(RequestOptions options) {
    _logger.i('📤 [${options.method}] ${options.uri}');
    if (options.data != null) {
      try {
        final prettyData =
            const JsonEncoder.withIndent('  ').convert(options.data);
        _logger.d('📦 Payload:\n$prettyData');
      } catch (_) {
        _logger.d('📦 Payload: ${options.data}');
      }
    }
  }

  //esponse
  void _logResponse(Response response) {
    _logger.i('✅ Response [${response.statusCode}]');
    try {
      final pretty = const JsonEncoder.withIndent('  ').convert(response.data);
      _logger.d(pretty);
    } catch (_) {
      _logger.d(response.data.toString());
    }
  }

  //error
  void _logError(DioException error) {
    _logger.e('❌ Error: ${error.message}');
    if (error.response != null) {
      try {
        final pretty =
            const JsonEncoder.withIndent('  ').convert(error.response?.data);
        _logger.w(pretty);
      } catch (_) {
        _logger.w(error.response.toString());
      }
    }
  }

  bool _shouldTryRefresh(DioException error) {
    final bool isUnauthorized = error.response?.statusCode == 401;
    final String path = error.requestOptions.path;
    final bool isRefreshCall = path.contains(ApiEndpoints.refreshToken);
    final String? refreshToken = di.get<StorageRepository>().getRefreshToken();
    final bool alreadyRetried = error.requestOptions.extra['__retried'] == true;
    return isUnauthorized &&
        !isRefreshCall &&
        !alreadyRetried &&
        refreshToken != null &&
        refreshToken.isNotEmpty;
  }

  Future<bool> _tryRefreshToken() async {
    try {
      final storage = di.get<StorageRepository>();
      final String? currentRefreshToken = storage.getRefreshToken();
      final String? currentAccessToken = storage.getAccessToken();
      if (currentRefreshToken == null || currentRefreshToken.isEmpty) {
        return false;
      }

      final Response<dynamic> response = await _dio.post(
        ApiEndpoints.refreshToken,
        data: {
          'refreshToken': currentRefreshToken,
          'accessToken': currentAccessToken ?? '',
        },
        options: Options(headers: {'Authorization': null}),
      );

      final dynamic data = response.data;
      // Expecting ApiResponse with data: { accessToken, refreshToken }
      final dynamic tokensJson =
          (data is Map<String, dynamic>) ? data['data'] : null;
      if (tokensJson is Map<String, dynamic>) {
        final String? newAccess = tokensJson['accessToken'] as String?;
        final String? newRefresh = tokensJson['refreshToken'] as String?;
        if ((newAccess != null && newAccess.isNotEmpty) &&
            (newRefresh != null && newRefresh.isNotEmpty)) {
          storage.setAccessToken(newAccess);
          storage.setRefreshToken(newRefresh);
          return true;
        }
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  /// * GET
  Future<Response<dynamic>> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// * POST
  Future<Response<dynamic>> post(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.post(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// * PUT
  Future<Response<dynamic>> put(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.put(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// * PATCH
  Future<Response<dynamic>> patch(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.patch(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// * DELETE
  Future<Response<dynamic>> delete(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.delete(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }
}
