import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import '../network/api_client.dart';
import '../network/api_endpoints.dart';
import '../storage/token_manager.dart';

/// Service Locator toàn cục cho Dependency Injection.
final sl = GetIt.instance;

/// Khởi tạo và đăng ký toàn bộ dependencies của ứng dụng.
Future<void> initDependencies() async {
  // Core (Network, Storage, ...)
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );
  sl.registerLazySingleton<TokenManager>(
    () => TokenManager(storage: sl<FlutterSecureStorage>()),
  );
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(
      dio: sl<Dio>(),
      tokenManager: sl<TokenManager>(),
      baseUrl: ApiEndpoints.baseUrl,
    ),
  );

  // Data Sources

  // Repositories

  // Use Cases / Blocs
}
