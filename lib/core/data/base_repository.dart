import '../network/api_exception.dart';
import 'result.dart';

/// Lớp cơ sở cho các Repository, chuẩn hóa việc bắt lỗi và trả về Result.
abstract class BaseRepository {
  const BaseRepository();

  /// Thực thi lời gọi DataSource và chuyển đổi kết quả/lỗi sang [Result].
  Future<Result<T>> safeCall<T>(Future<T> Function() call) async {
    try {
      final data = await call();
      return Success<T>(data);
    } on ApiException catch (e) {
      return Failure<T>(e);
    } catch (e) {
      return Failure<T>(
        ApiException(message: e.toString()),
      );
    }
  }
}
