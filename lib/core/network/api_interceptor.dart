import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../storage/token_manager.dart';
import 'api_endpoints.dart';

/// Interceptor tự động gắn Access Token và xử lý làm mới Refresh Token khi gặp 401.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required Dio dio,
    required TokenManager tokenManager,
    this.onUnauthorized,
  })  : _dio = dio,
        _tokenManager = tokenManager;

  final Dio _dio;
  final TokenManager _tokenManager;
  final VoidCallback? onUnauthorized;

  Completer<String?>? _refreshCompleter;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenManager.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final isRefreshRequest = err.requestOptions.path == ApiEndpoints.refreshToken;
    final alreadyRetried = err.requestOptions.extra['_retried'] == true;

    if (statusCode == 401 && !isRefreshRequest && !alreadyRetried) {
      final newToken = await _refreshAccessToken();
      if (newToken != null && newToken.isNotEmpty) {
        final options = err.requestOptions;
        options.headers['Authorization'] = 'Bearer $newToken';
        options.extra['_retried'] = true;

        try {
          final response = await _dio.fetch<dynamic>(options);
          return handler.resolve(response);
        } on DioException catch (retryError) {
          return handler.next(retryError);
        }
      }
    }

    handler.next(err);
  }

  Future<String?> _refreshAccessToken() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    _refreshCompleter = Completer<String?>();
    try {
      final refreshToken = await _tokenManager.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        await _handleUnauthorized();
        _refreshCompleter!.complete(null);
        return null;
      }

      // Dùng Dio riêng để tránh lặp vô hạn qua AuthInterceptor.
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: _dio.options.baseUrl,
          headers: const {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      final response = await refreshDio.post<Map<String, dynamic>>(
        ApiEndpoints.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      final data = response.data;
      final newAccessToken = data?['access_token'] as String?;
      final newRefreshToken = data?['refresh_token'] as String?;

      if (newAccessToken != null && newAccessToken.isNotEmpty) {
        await _tokenManager.saveTokens(
          accessToken: newAccessToken,
          refreshToken: newRefreshToken ?? refreshToken,
        );
        _refreshCompleter!.complete(newAccessToken);
        return newAccessToken;
      }

      await _handleUnauthorized();
      _refreshCompleter!.complete(null);
      return null;
    } catch (_) {
      await _handleUnauthorized();
      _refreshCompleter!.complete(null);
      return null;
    } finally {
      _refreshCompleter = null;
    }
  }

  Future<void> _handleUnauthorized() async {
    await _tokenManager.clearTokens();
    onUnauthorized?.call();
  }
}

/// Tạo LogInterceptor chỉ ghi log ở chế độ Debug.
Interceptor createLogInterceptor() {
  return LogInterceptor(
    request: kDebugMode,
    requestHeader: kDebugMode,
    requestBody: kDebugMode,
    responseHeader: false,
    responseBody: kDebugMode,
    error: kDebugMode,
    logPrint: (object) {
      if (kDebugMode) {
        debugPrint(object.toString());
      }
    },
  );
}
