import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/networking/api_error_model.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';

part 'deep_link_state.freezed.dart';

@freezed
class DeepLinkState with _$DeepLinkState {
  const factory DeepLinkState.initial() = _Initial;
  const factory DeepLinkState.loading() = Loading;
  const factory DeepLinkState.success(LearningObjectModel learningObject) = Success;
  const factory DeepLinkState.empty(String message) = Empty;
  const factory DeepLinkState.error({required ApiErrorModel error}) = Error;
}
