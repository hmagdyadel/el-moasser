import 'package:freezed_annotation/freezed_annotation.dart';
part 'subject_states.freezed.dart';
@Freezed()
class SubjectStates<T> with _$SubjectStates<T>{
  const factory SubjectStates.initial()=Initial;
  const factory SubjectStates.loading()=Loading;
  const factory SubjectStates.loaded()=Loaded;
  const factory SubjectStates.emptyInput()=EmptyInput;
  const factory SubjectStates.success(T data)=Success<T>;

  const factory SubjectStates.error({required String message})=Error;
}