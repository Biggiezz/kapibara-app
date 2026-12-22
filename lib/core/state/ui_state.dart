import 'package:equatable/equatable.dart';

/// Trạng thái UI chuẩn dùng chung cho Bloc/Cubit (Initial, Loading, Success, Error).
sealed class UiState<T> extends Equatable {
  const UiState();

  bool get isInitial => this is UiInitial<T>;
  bool get isLoading => this is UiLoading<T>;
  bool get isSuccess => this is UiSuccess<T>;
  bool get isError => this is UiError<T>;

  T? get dataOrNull => switch (this) {
        UiSuccess<T>(:final data) => data,
        _ => null,
      };

  String? get errorMessage => switch (this) {
        UiError<T>(:final message) => message,
        _ => null,
      };

  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, int? statusCode) error,
  }) {
    return switch (this) {
      UiInitial<T>() => initial(),
      UiLoading<T>() => loading(),
      UiSuccess<T>(:final data) => success(data),
      UiError<T>(:final message, :final statusCode) => error(message, statusCode),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function(T data)? success,
    R Function(String message, int? statusCode)? error,
    required R Function() orElse,
  }) {
    return switch (this) {
      UiInitial<T>() => initial != null ? initial() : orElse(),
      UiLoading<T>() => loading != null ? loading() : orElse(),
      UiSuccess<T>(:final data) => success != null ? success(data) : orElse(),
      UiError<T>(:final message, :final statusCode) =>
        error != null ? error(message, statusCode) : orElse(),
    };
  }

  @override
  List<Object?> get props => [];
}

final class UiInitial<T> extends UiState<T> {
  const UiInitial();
}

final class UiLoading<T> extends UiState<T> {
  const UiLoading();
}

final class UiSuccess<T> extends UiState<T> {
  const UiSuccess(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

final class UiError<T> extends UiState<T> {
  const UiError(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}
