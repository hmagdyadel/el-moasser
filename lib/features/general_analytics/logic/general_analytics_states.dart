import 'package:freezed_annotation/freezed_annotation.dart';

part 'general_analytics_states.freezed.dart';

@Freezed()
class GeneralAnalyticsStates<T> with _$GeneralAnalyticsStates<T> {
  const factory GeneralAnalyticsStates.initial() = Initial;

  const factory GeneralAnalyticsStates.loading() = Loading;

  const factory GeneralAnalyticsStates.emptySubject() = EmptySubject;

  const factory GeneralAnalyticsStates.success(T data) = Success<T>;

  const factory GeneralAnalyticsStates.error({required String message}) = Error;

  const factory GeneralAnalyticsStates.loadingLastActivities() = LoadingLastActivities;

  const factory GeneralAnalyticsStates.emptyInputLastActivities() = EmptyInputLastActivities;

  const factory GeneralAnalyticsStates.successLastActivities(T data) = SuccessLastActivities<T>;

  const factory GeneralAnalyticsStates.errorLastActivities({required String message}) = ErrorLastActivities;
}
