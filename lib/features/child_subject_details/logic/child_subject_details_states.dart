import 'package:freezed_annotation/freezed_annotation.dart';

part 'child_subject_details_states.freezed.dart';

@Freezed()
class ChildSubjectDetailsStates<T> with _$ChildSubjectDetailsStates<T> {
  const factory ChildSubjectDetailsStates.initial() = Initial;

  const factory ChildSubjectDetailsStates.loading() = Loading;

  const factory ChildSubjectDetailsStates.loaded() = Loaded;

  const factory ChildSubjectDetailsStates.emptyInput() = EmptyInput;

  const factory ChildSubjectDetailsStates.success(T data)  = Success<T>;

  const factory ChildSubjectDetailsStates.error({required String message}) = Error;


}
