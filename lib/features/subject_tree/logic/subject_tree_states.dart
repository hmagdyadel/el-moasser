import 'package:freezed_annotation/freezed_annotation.dart';
part 'subject_tree_states.freezed.dart';
@Freezed()
class SubjectTreeStates<T> with _$SubjectTreeStates<T>{
  const factory SubjectTreeStates.initial()=Initial;
  const factory SubjectTreeStates.loading()=Loading;
  const factory SubjectTreeStates.loaded()=Loaded;
  const factory SubjectTreeStates.emptyInput()=EmptyInput;
  const factory SubjectTreeStates.success(T data)=Success<T>;

  const factory SubjectTreeStates.error({required String message})=Error;
}