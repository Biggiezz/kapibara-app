import '../network/api_client.dart';

/// Lớp cơ sở cho các Remote DataSource sử dụng ApiClient.
abstract class BaseRemoteDataSource {
  const BaseRemoteDataSource(this.apiClient);

  final ApiClient apiClient;
}
