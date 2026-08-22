import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'assistant_teachers_state.freezed.dart';

@Freezed()
class AssistantTeachersState<T> with _$AssistantTeachersState<T> {
  const factory AssistantTeachersState.initial() = _Initial;
  const factory AssistantTeachersState.loading() = Loading;
  const factory AssistantTeachersState.loaded(T data) = Loaded<T>;
  const factory AssistantTeachersState.empty() = Empty;
  const factory AssistantTeachersState.searchLoading() = SearchLoading;
  const factory AssistantTeachersState.searchSuccess(T data) = SearchSuccess<T>;
  const factory AssistantTeachersState.addSuccess(T data) = AddSuccess<T>;
  const factory AssistantTeachersState.deleteSuccess(T data) = DeleteSuccess<T>;
  const factory AssistantTeachersState.error({required ApiErrorModel error}) = Error;
}
