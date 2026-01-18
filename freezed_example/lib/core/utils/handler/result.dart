import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:freezed_example/core/utils/error/app_failure.dart';
part 'result.freezed.dart';

@freezed
sealed class Result<T> with _$Result<T> {
  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(AppFailure error) = Failure<T>;
}
