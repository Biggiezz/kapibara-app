import 'package:dio/dio.dart';

/// Lớp ngoại lệ chuẩn cho toàn bộ lỗi API trong ứng dụng.
class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  final String message;
  final int? statusCode;
  final dynamic data;

  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          message: 'Kết nối máy chủ quá thời gian. Vui lòng thử lại.',
        );
      case DioExceptionType.sendTimeout:
        return const ApiException(
          message: 'Gửi dữ liệu quá thời gian. Vui lòng thử lại.',
        );
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'Phản hồi từ máy chủ quá thời gian. Vui lòng thử lại.',
        );
      case DioExceptionType.transformTimeout:
        return const ApiException(
          message: 'Xử lý dữ liệu quá thời gian. Vui lòng thử lại.',
        );
      case DioExceptionType.badCertificate:
        return const ApiException(
          message: 'Chứng chỉ bảo mật không hợp lệ.',
        );
      case DioExceptionType.cancel:
        return const ApiException(
          message: 'Yêu cầu đã bị hủy.',
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          message: 'Không có kết nối mạng. Vui lòng kiểm tra lại.',
        );
      case DioExceptionType.badResponse:
        return _fromStatusCode(
          error.response?.statusCode,
          error.response?.data,
        );
      case DioExceptionType.unknown:
        return ApiException(
          message: error.message ?? 'Đã xảy ra lỗi không xác định.',
        );
    }
  }

  static ApiException _fromStatusCode(int? statusCode, dynamic data) {
    final serverMessage = _extractMessage(data);

    switch (statusCode) {
      case 400:
        return ApiException(
          message: serverMessage ?? 'Yêu cầu không hợp lệ.',
          statusCode: statusCode,
          data: data,
        );
      case 401:
        return ApiException(
          message: serverMessage ?? 'Phiên đăng nhập đã hết hạn.',
          statusCode: statusCode,
          data: data,
        );
      case 403:
        return ApiException(
          message: serverMessage ?? 'Bạn không có quyền thực hiện thao tác này.',
          statusCode: statusCode,
          data: data,
        );
      case 404:
        return ApiException(
          message: serverMessage ?? 'Không tìm thấy dữ liệu yêu cầu.',
          statusCode: statusCode,
          data: data,
        );
      case 409:
        return ApiException(
          message: serverMessage ?? 'Dữ liệu bị xung đột.',
          statusCode: statusCode,
          data: data,
        );
      case 422:
        return ApiException(
          message: serverMessage ?? 'Dữ liệu gửi lên không hợp lệ.',
          statusCode: statusCode,
          data: data,
        );
      case 500:
      case 502:
      case 503:
        return ApiException(
          message: serverMessage ?? 'Máy chủ đang gặp sự cố. Vui lòng thử lại sau.',
          statusCode: statusCode,
          data: data,
        );
      default:
        return ApiException(
          message: serverMessage ?? 'Đã xảy ra lỗi (Mã: $statusCode).',
          statusCode: statusCode,
          data: data,
        );
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final msg = data['message'] ?? data['error'] ?? data['detail'];
      if (msg is String && msg.trim().isNotEmpty) {
        return msg;
      }
    }
    return null;
  }

  @override
  String toString() => 'ApiException(statusCode: $statusCode, message: $message)';
}
