import 'package:freezed_annotation/freezed_annotation.dart';
part 'governorates_status.freezed.dart';
@Freezed()
class GovernoratesStates<T> with _$GovernoratesStates<T>{
  const factory GovernoratesStates.initialGovernorates()=InitialGovernorates;
  const factory GovernoratesStates.loadingGovernorates()=LoadingGovernorates;
  const factory GovernoratesStates.loadedGovernorates()=LoadedGovernorates;
  const factory GovernoratesStates.emptyInputGovernorates()=EmptyInputGovernorates;
  const factory GovernoratesStates.successGovernorates(T data)=SuccessGovernorates<T>;
  const factory GovernoratesStates.errorGovernorates({required String message})=ErrorGovernorates;
}