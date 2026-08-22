import 'package:freezed_annotation/freezed_annotation.dart';

part 'subject_statistics_states.freezed.dart';

@Freezed()
class SubjectStatisticsStates<T> with _$SubjectStatisticsStates<T> {
  const factory SubjectStatisticsStates.initial() = _Initial;
  const factory SubjectStatisticsStates.loading() = Loading;
  const factory SubjectStatisticsStates.empty() = Empty;
  const factory SubjectStatisticsStates.success(T data) = Success<T>;
  const factory SubjectStatisticsStates.error({required String message}) = Error;
}



