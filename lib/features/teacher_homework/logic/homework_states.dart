import 'package:freezed_annotation/freezed_annotation.dart';
part 'homework_states.freezed.dart';

@Freezed()
class HomeworkStates<T> with _$HomeworkStates<T> {
  const factory HomeworkStates.initial() = InitialHomework;
  const factory HomeworkStates.loading() = LoadingHomework;
  const factory HomeworkStates.loaded() = LoadedHomework;
  const factory HomeworkStates.success(T data) = SuccessHomework<T>;
  const factory HomeworkStates.error({required String message}) = ErrorHomework;
  const factory HomeworkStates.createSuccess() = CreateSuccessHomework;
  const factory HomeworkStates.loadingMore() = LoadingMoreHomework;
}
