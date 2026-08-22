import 'package:freezed_annotation/freezed_annotation.dart';
part 'directorates_states.freezed.dart';
@Freezed()
class DirectoratesStates<T> with _$DirectoratesStates<T>{
  const factory DirectoratesStates.initialDirectorates()=InitialDirectorates;
  const factory DirectoratesStates.loadingDirectorates()=LoadingDirectorates;
  const factory DirectoratesStates.loadedDirectorates()=LoadedDirectorates;
  const factory DirectoratesStates.emptyInputDirectorates()=EmptyInputDirectorates;
  const factory DirectoratesStates.successDirectorates(T data)=SuccessDirectorates<T>;
  const factory DirectoratesStates.errorDirectorates({required String message})=ErrorDirectorates;
}