import 'package:freezed_annotation/freezed_annotation.dart';
part 'schools_states.freezed.dart';
@Freezed()
class SchoolsStates<T> with _$SchoolsStates<T>{
  const factory SchoolsStates.initialSchools()=InitialSchools;
  const factory SchoolsStates.loadingSchools()=LoadingSchoolss;
  const factory SchoolsStates.loadedSchools()=LoadedSchools;
  const factory SchoolsStates.emptyInputSchools()=EmptyInputSchools;
  const factory SchoolsStates.successSchools(T data)=SuccessSchools<T>;
  const factory SchoolsStates.errorSchools({required String message})=ErrorSchools;
}