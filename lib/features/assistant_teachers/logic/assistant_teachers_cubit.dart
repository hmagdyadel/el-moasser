import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/networking/api_error_model.dart';
import '../data/models/course_moderator_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/repo/assistant_teachers_repo.dart';
import 'assistant_teachers_state.dart';

class AssistantTeachersCubit extends Cubit<AssistantTeachersState> {
  final AssistantTeachersRepo _repo;

  AssistantTeachersCubit(this._repo) : super(const AssistantTeachersState.initial());

  List<CourseModeratorModel>? assistantTeachers;
  String? courseName;
  String? errorMessage;

  Future<void> getAssistantTeachers(String courseId) async {
    try {
      emit(const AssistantTeachersState.loading());
      final response = await _repo.getAssistantTeachers(courseId);
      if (isClosed) return;
      response.when(
        success: (data) {
          assistantTeachers = data?.moderators;
          courseName = data?.courseName;
          if (assistantTeachers?.isEmpty ?? true) {
            emit(const AssistantTeachersState.empty());
          } else {
            emit(AssistantTeachersState.loaded(assistantTeachers!));
          }
        },
        failure: (error) {
          emit(AssistantTeachersState.error(error: error));
        },
      );
    } catch (e) {
      if (isClosed) return;
      emit(AssistantTeachersState.error(
        error: ApiErrorModel(errorMessage: e.toString()),
      ));
    }
  }

  Future<void> searchForTeacher({required String searchKey}) async {
    try {
      emit(const AssistantTeachersState.searchLoading());
      if (searchKey.isEmpty) {
        errorMessage = "phone_hint_error".tr();
        emit(AssistantTeachersState.error(
          error: ApiErrorModel(errorMessage: errorMessage!),
        ));
        return;
      }

      final response = await _repo.searchForTeacher(searchKey);
      if (isClosed) return;
      response.when(
        success: (data) {
          errorMessage = null;
          final found = data?.firstOrNull;
          if (found != null) {
            emit(AssistantTeachersState.searchSuccess(found));
          } else {
            emit(AssistantTeachersState.error(
              error: ApiErrorModel(
                errorMessage: 'no_person_found_with_entered_data'.tr(),
              ),
            ));
          }
        },
        failure: (error) {
          errorMessage = error.errorMessage;
          emit(AssistantTeachersState.error(
            error: ApiErrorModel(errorMessage: error.toString()),
          ));
        },
      );
    } catch (e) {
      if (isClosed) return;
      emit(AssistantTeachersState.error(
        error: ApiErrorModel(errorMessage: e.toString()),
      ));
    }
  }

  Future<void> addAssistantTeacher({
    required String courseId,
    required String targetUserId,
  }) async {
    try {
      emit(const AssistantTeachersState.loading());
      final response = await _repo.addAssistantTeacher(courseId, targetUserId);
      if (isClosed) return;
      response.when(
        success: (data) {
          emit(AssistantTeachersState.addSuccess(
            "assistant_teacher_added_successfully".tr(),
          ));
        },
        failure: (error) {
          emit(AssistantTeachersState.error(error: error));
        },
      );
    } catch (e) {
      if (isClosed) return;
      emit(AssistantTeachersState.error(
        error: ApiErrorModel(errorMessage: e.toString()),
      ));
    }
  }

  Future<void> deleteAssistantTeacher({
    required String courseId,
    required String teacherId,
  }) async {
    try {
      emit(const AssistantTeachersState.loading());
      final response = await _repo.deleteAssistantTeacher(courseId, teacherId);
      if (isClosed) return;
      response.when(
        success: (_) {
          emit(AssistantTeachersState.deleteSuccess(
            "assistant_teacher_deleted_successfully".tr(),
          ));
        },
        failure: (error) {
          emit(AssistantTeachersState.error(error: error));
        },
      );
    } catch (e) {
      if (isClosed) return;
      emit(AssistantTeachersState.error(
        error: ApiErrorModel(errorMessage: e.toString()),
      ));
    }
  }
}
