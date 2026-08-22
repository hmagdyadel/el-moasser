import 'package:el_moasser_app/features/subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repos/teacher_courses_main_repo.dart';
import 'teacher_courses_main_state.dart';
import '../../../core/networking/api_result.dart';

class TeacherCoursesMainCubit extends Cubit<TeacherCoursesMainState> {
  final TeacherCoursesMainRepo _libraryRepo;

  TeacherCoursesMainCubit(this._libraryRepo)
    : super(TeacherCoursesMainState.initial());

  List<TeacherCoursesModel>? currentCourseList;
  List<TeacherCoursesModel>? archivedCoursesList;
  String? currentSubjectId;
  String? currentGradeId;
  String? currentTermId;

  /// Every term seen on a course so far, keyed by term id. The terms endpoint
  /// is grade-scoped and can come back empty, so the filter sheet falls back to
  /// this. It only ever grows, so applying a filter never shrinks the options.
  final Map<String, TermModel> knownTerms = {};

  List<TermModel> get knownTermsList {
    final terms = knownTerms.values.toList();
    terms.sort((a, b) => (a.key ?? 0).compareTo(b.key ?? 0));
    return terms;
  }

  /// The my-courses endpoint ignores the subject/grade/term query params, so
  /// the selection is enforced here on the response.
  List<TeacherCoursesModel> _applyFilters(List<TeacherCoursesModel> courses) {
    return courses.where((c) {
      if (currentSubjectId != null &&
          c.subject?.id != currentSubjectId &&
          c.subjectId != currentSubjectId) {
        return false;
      }
      if (currentGradeId != null && c.subject?.gradeId != currentGradeId) {
        return false;
      }
      if (currentTermId != null && c.subject?.term?.id != currentTermId) {
        return false;
      }
      return true;
    }).toList();
  }

  void _rememberTerms(List<TeacherCoursesModel> courses) {
    for (final course in courses) {
      final term = course.subject?.term;
      if (term?.id != null) knownTerms[term!.id!] = term;
    }
  }

  /// [isSilent] refetches without clearing the lists or emitting a loading
  /// state, so the tabs keep their content instead of flashing skeletons. Used
  /// after an action the user already saw the result of — archiving a course,
  /// restoring it — where a full loading pass reads as the screen breaking.
  Future<void> getTeacherCourses({bool? isArchived, bool isSilent = false}) async {
    if (isArchived == null) {
      if (!isSilent) {
        currentCourseList?.clear();
        archivedCoursesList?.clear();
        emit(const TeacherCoursesMainState.loading());
      }

      try {
        final activeFuture = _libraryRepo.getTeacherCourses(
          useMock: false,
          subjectId: currentSubjectId,
          gradeId: currentGradeId,
          termId: currentTermId,
          isArchived: false,
        );
        final archivedFuture = _libraryRepo.getTeacherCourses(
          useMock: false,
          subjectId: currentSubjectId,
          gradeId: currentGradeId,
          termId: currentTermId,
          isArchived: true,
        );

        final results = await Future.wait([activeFuture, archivedFuture]);

        var activeFiltered = <TeacherCoursesModel>[];
        var archivedFiltered = <TeacherCoursesModel>[];

        results[0].whenOrNull(success: (data) => activeFiltered = data ?? []);
        results[1].whenOrNull(success: (data) => archivedFiltered = data ?? []);

        _rememberTerms(activeFiltered);
        _rememberTerms(archivedFiltered);

        activeFiltered = _applyFilters(activeFiltered);
        archivedFiltered = _applyFilters(archivedFiltered);

        currentCourseList = activeFiltered;
        archivedCoursesList = archivedFiltered;
        emit(TeacherCoursesMainState.success(activeFiltered));
      } catch (e) {
        debugPrint("e ${e.toString()}");
        emit(TeacherCoursesMainState.error(message: e.toString()));
      }
      return;
    }

    final bool fetchArchived = isArchived;
    if (!isSilent) {
      if (fetchArchived) {
        archivedCoursesList?.clear();
      } else {
        currentCourseList?.clear();
      }
      emit(const TeacherCoursesMainState.loading());
    }

    try {
      final response = await _libraryRepo.getTeacherCourses(
        useMock: false,
        subjectId: currentSubjectId,
        gradeId: currentGradeId,
        termId: currentTermId,
        isArchived: fetchArchived,
      );
      response.when(
        success: (responseList) {
          var filtered = responseList ?? [];
          _rememberTerms(filtered);
          filtered = _applyFilters(filtered);

          if (fetchArchived) {
            archivedCoursesList = filtered;
          } else {
            currentCourseList = filtered;
          }
          emit(TeacherCoursesMainState.success(filtered));
        },
        failure: (error) {
          emit(
            TeacherCoursesMainState.error(message: error.errorMessage ?? ''),
          );
        },
      );
    } catch (e) {
      debugPrint("e ${e.toString()}");
      emit(TeacherCoursesMainState.error(message: e.toString()));
    }
  }

  List<String> getSelectedCourses() {
    var list =
        currentCourseList
            ?.where((course) => (course.isSelected))
            .toList()
            .map((course) => course.channel?.id ?? "")
            .toList() ??
        [];
    return list;
  }

  void changeCourseSelection(int index) {
    currentCourseList![index].isSelected =
        !(currentCourseList![index].isSelected);
    emit(
      TeacherCoursesMainState.success(
        "$index ${currentCourseList![index].isSelected}",
      ),
    );
  }

  void onCourseRemoved(dynamic course) {
    selectedCourses.removeWhere(
      (c) => c.id == (course as TeacherCoursesModel).id,
    );
    emit(TeacherCoursesMainState.success(selectedCourses.length));
  }

  List<TeacherCoursesModel> selectedCourses = [];

  void onCoursesConfirmed(List<dynamic> courses) {
    selectedCourses = courses.cast<TeacherCoursesModel>();
    emit(TeacherCoursesMainState.success(selectedCourses.length));
  }
}
