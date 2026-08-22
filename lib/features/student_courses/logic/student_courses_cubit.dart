import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/student_course_model.dart';
import '../data/repos/student_courses_repo.dart';
import 'student_courses_state.dart';
import '../../../../core/networking/api_result.dart';

class StudentCoursesCubit extends Cubit<StudentCoursesState> {
  final StudentCoursesRepo _repo;

  StudentCoursesCubit(this._repo) : super(const StudentCoursesState.initial());

  List<StudentCourseModel> currentCourseList = [];
  List<StudentCourseModel> archivedCoursesList = [];

  /// Whether each list has come back from the server at least once. An empty
  /// list is a valid answer, so emptiness can't stand in for "not loaded yet" —
  /// the tabs use these to avoid refetching what they already have.
  bool currentLoaded = false;
  bool archivedLoaded = false;

  /// [isSilent] refetches without clearing the lists or emitting a loading
  /// state, so the tabs keep their content instead of flashing skeletons. Used
  /// after an action the student already saw the result of — archiving a
  /// course, leaving one — where a full loading pass reads as a broken screen.
  Future<void> getCourses({bool? isArchived, bool isSilent = false}) async {
    if (isArchived == null) {
      if (!isSilent) {
        currentCourseList = [];
        archivedCoursesList = [];
        emit(const StudentCoursesState.loading());
      }

      try {
        final activeFuture = _repo.getCourses(isArchived: false);
        final archivedFuture = _repo.getCourses(isArchived: true);

        final results = await Future.wait([activeFuture, archivedFuture]);

        var activeFiltered = <StudentCourseModel>[];
        var archivedFiltered = <StudentCourseModel>[];

        results[0].whenOrNull(success: (data) => activeFiltered = data ?? []);
        results[1].whenOrNull(success: (data) => archivedFiltered = data ?? []);

        currentCourseList = activeFiltered;
        archivedCoursesList = archivedFiltered;
        currentLoaded = true;
        archivedLoaded = true;

        if (currentCourseList.isEmpty && archivedCoursesList.isEmpty) {
          emit(const StudentCoursesState.empty());
        } else {
          emit(StudentCoursesState.success(activeFiltered));
        }
      } catch (e) {
        debugPrint('StudentCoursesCubit error: $e');
        emit(StudentCoursesState.error(message: e.toString()));
      }
      return;
    }

    final bool fetchArchived = isArchived;
    if (!isSilent) {
      if (fetchArchived) {
        archivedCoursesList = [];
      } else {
        currentCourseList = [];
      }
      emit(const StudentCoursesState.loading());
    }

    try {
      final response = await _repo.getCourses(isArchived: fetchArchived);
      response.when(
        success: (data) {
          final filtered = data ?? [];
          if (fetchArchived) {
            archivedCoursesList = filtered;
            archivedLoaded = true;
          } else {
            currentCourseList = filtered;
            currentLoaded = true;
          }

          if (currentCourseList.isEmpty && archivedCoursesList.isEmpty) {
            emit(const StudentCoursesState.empty());
          } else {
            emit(StudentCoursesState.success(filtered));
          }
        },
        failure: (error) {
          emit(
            StudentCoursesState.error(
              message: error.errorMessage ?? 'Unknown error',
            ),
          );
        },
      );
    } catch (e) {
      debugPrint('StudentCoursesCubit error: $e');
      emit(StudentCoursesState.error(message: e.toString()));
    }
  }

  Future<String?> joinCourse(String courseCode) async {
    emit(const StudentCoursesState.loading());
    try {
      final response = await _repo.joinCourse(courseCode);
      return response.when(
        success: (message) {
          //getCourses(); // Reload courses on success
          return message; // This is the successMessage from the API
        },
        failure: (error) {
          emit(StudentCoursesState.error(message: error.errorMessage ?? 'Unknown error'));
         // getCourses(); // Revert back to success state with existing courses
          return null;
        },
      );
    } catch (e) {
      emit(StudentCoursesState.error(message: e.toString()));
     // getCourses(); // Revert
      return null;
    }
  }


  /// Toggles a course's archived state (no payload — the backend flips it),
  /// then refreshes the list. Returns true on success.
  Future<bool> toggleArchiveCourse(String courseId) async {
    try {
      final response = await _repo.toggleArchiveCourse(courseId);
      return await response.when(
        success: (message) async {
          // Silent: the caller reports the result, so the lists update in
          // place instead of flashing skeletons.
          //
          // Awaited: callers treat this returning true as "the move is done".
          // Firing it off unawaited meant a menu reopened straight afterwards
          // still read the pre-toggle lists and offered the wrong action.
          await getCourses(isSilent: true);
          return true;
        },
        failure: (error) async {
          return false;
        },
      );
    } catch (e) {
      debugPrint('Toggle archive course error: $e');
      return false;
    }
  }

  Future<bool> leaveCourse(String courseId) async {
    // We don't emit global loading state here to prevent screen flashes, 
    // or we can handle it in a separate cubit if needed.
    // For now, let's just return true if success.
    try {
      final response = await _repo.leaveCourse(courseId);
      return response.when(
        success: (message) {
          // Silent: the caller reports the result, so the lists update in
          // place instead of flashing skeletons.
          getCourses(isSilent: true);
          return true;
        },
        failure: (error) {
          return false;
        },
      );
    } catch (e) {
      debugPrint('Leave course error: $e');
      return false;
    }
  }
}
