import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/lesson_contents_response.dart';
import '../data/repos/lesson_contents_repo.dart';
import 'lesson_contents_states.dart';

class LessonContentsCubit extends Cubit<LessonContentsStates> {
  final LessonContentsRepo _repo;

  LessonContentsCubit(this._repo) : super(const LessonContentsStates.initial());

  List<LearningObjectModel> losModels = [];
  String? _lastNodeId;

  /// [silent] keeps the objects already on screen while the new ones are
  /// fetched, instead of emptying the list and emitting loading. Used when the
  /// student comes back from an object and only the degrees change: the point
  /// alert used to cover that reload, but objects that award nothing have no
  /// alert, so the skeletons would flash in the student's face.
  void getLearningObject(String nodeId, {bool silent = false}) async {
    _lastNodeId = nodeId;
    if (!silent) {
      losModels.clear();
      emit(const LessonContentsStates.loading());
    }

    try {
      final response = await _repo.getLearningObject(nodeId);
      response.when(
        success: (response) {
          losModels = response!;
          emit(LessonContentsStates.success(response));
        },
        failure: (error) {
          emit(LessonContentsStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(LessonContentsStates.error(message: e.toString()));
    }
  }

  /// Re-fetches learning objects using the last nodeId
  void refreshLearningObjects() {
    if (_lastNodeId != null) {
      getLearningObject(_lastNodeId!, silent: losModels.isNotEmpty);
    }
  }

  Future<bool> bookmarkItem(String learningObjectId) async {
    try {
      final response = await _repo.bookmarkItem(learningObjectId);
      return response.when(
        success: (_) => true,  // API call succeeded regardless of the returned bool value
        failure: (_) => false,
      );
    } catch (e) {
      return false;
    }
  }
}
