import 'package:nmaxnav_flutter/core/error/failures.dart';

/// Result type for handling operations that can fail.
/// This is a functional programming approach to error handling.
sealed class Result<T> {
  const Result();

  /// Creates a successful result with the given data.
  factory Result.success(T data) => Success<T>(data);

  /// Creates a failed result with the given failure.
  factory Result.failure(Failure failure) => Failure_<T>(failure);

  /// Returns true if this is a successful result.
  bool isSuccess() => this is Success<T>;

  /// Returns true if this is a failed result.
  bool isFailure() => this is Failure_<T>;

  /// Get the data if successful, or null if failed.
  T? get dataOrNull {
    if (this is Success<T>) {
      return (this as Success<T>).data;
    }
    return null;
  }

  /// Get the failure if failed, or null if successful.
  Failure? get failureOrNull {
    if (this is Failure_<T>) {
      return (this as Failure_<T>).failure;
    }
    return null;
  }

  /// Execute one of two callbacks based on the result state.
  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T data) onSuccess,
  ) {
    if (this is Success<T>) {
      return onSuccess((this as Success<T>).data);
    } else {
      return onFailure((this as Failure_<T>).failure);
    }
  }

  /// Execute a callback if successful, return the result otherwise.
  Result<R> andThen<R>(Result<R> Function(T data) fn) {
    if (this is Success<T>) {
      return fn((this as Success<T>).data);
    } else {
      return Result.failure((this as Failure_<T>).failure);
    }
  }

  /// Execute a callback on the data if successful.
  Result<T> map(void Function(T data) fn) {
    if (this is Success<T>) {
      fn((this as Success<T>).data);
      return this;
    } else {
      return this;
    }
  }

  /// Transform the data if successful.
  Result<R> mapData<R>(R Function(T data) fn) {
    if (this is Success<T>) {
      try {
        return Result.success(fn((this as Success<T>).data));
      } catch (e) {
        return Result.failure(exceptionToFailure(e));
      }
    } else {
      return Result.failure((this as Failure_<T>).failure);
    }
  }

  /// Get the data or throw if failed.
  T get dataOrThrow {
    if (this is Success<T>) {
      return (this as Success<T>).data;
    } else {
      throw (this as Failure_<T>).failure;
    }
  }

  /// Get the data or return a default value if failed.
  T getDataOrElse(T defaultValue) {
    return dataOrNull ?? defaultValue;
  }
}

/// Represents a successful result with data.
class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Success<T> && runtimeType == other.runtimeType && data == other.data;

  @override
  int get hashCode => data.hashCode;

  @override
  String toString() => 'Success($data)';
}

/// Represents a failed result with a failure.
class Failure_<T> extends Result<T> {
  final Failure failure;

  const Failure_(this.failure);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure_<T> && runtimeType == other.runtimeType && failure == other.failure;

  @override
  int get hashCode => failure.hashCode;

  @override
  String toString() => 'Failure($failure)';
}

// Extension methods for working with Results more conveniently
extension ResultExtensions<T> on Result<T> {
  /// Execute a callback only when successful.
  void onSuccess(void Function(T data) callback) {
    if (this is Success<T>) {
      callback((this as Success<T>).data);
    }
  }

  /// Execute a callback only when failed.
  void onFailure(void Function(Failure failure) callback) {
    if (this is Failure_<T>) {
      callback((this as Failure_<T>).failure);
    }
  }

  /// Returns true if the failure matches a specific type.
  bool isFailureType<F extends Failure>() {
    return failureOrNull is F;
  }

  /// Returns true if the data satisfies a predicate.
  bool where(bool Function(T data) predicate) {
    final data = dataOrNull;
    return data != null && predicate(data);
  }

  /// Returns the data if it matches a predicate, otherwise a failure.
  Result<T> filter(bool Function(T data) predicate, {required Failure Failure}) {
    final data = dataOrNull;
    if (data != null && predicate(data)) {
      return this;
    } else {
      return Result.failure(Failure);
    }
  }

  /// Chains multiple results together, stopping at first failure.
  static Result<T> sequence<T>(Iterable<Result<T>> results) {
    for (final result in results) {
      if (result.isFailure()) {
        return result;
      }
    }
    return results.first;
  }

  /// Combines multiple results into a result of lists.
  static Result<List<T>> all<T>(Iterable<Result<T>> results) {
    final dataList = <T>[];
    for (final result in results) {
      if (result.isFailure()) {
        return Result.failure(result.failureOrNull!);
      }
      dataList.add(result.dataOrNull!);
    }
    return Result.success(dataList);
  }
}

// Async result support
typedef FutureResult<T> = Future<Result<T>>;

extension FutureResultExtensions<T> on FutureResult<T> {
  /// Execute a callback when the future completes successfully.
  Future<void> onSuccess(void Function(T data) callback) async {
    final result = await this;
    if (result.isSuccess()) {
      callback(result.dataOrNull!);
    }
  }

  /// Execute a callback when the future completes with failure.
  Future<void> onFailure(void Function(Failure failure) callback) async {
    final result = await this;
    if (result.isFailure()) {
      callback(result.failureOrNull!);
    }
  }

  /// Chain async operations.
  FutureResult<R> andThen<R>(FutureResult<R> Function(T data) fn) async {
    final result = await this;
    if (result.isSuccess()) {
      return fn(result.dataOrNull!);
    } else {
      return Result.failure(result.failureOrNull!);
    }
  }

  /// Transform the data asynchronously.
  FutureResult<R> mapData<R>(Future<R> Function(T data) fn) async {
    final result = await this;
    if (result.isSuccess()) {
      try {
        final data = await fn(result.dataOrNull!);
        return Result.success(data);
      } catch (e) {
        return Result.failure(exceptionToFailure(e));
      }
    } else {
      return Result.failure(result.failureOrNull!);
    }
  }
}
