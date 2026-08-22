import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/model/homework_model.dart';
import '../data/model/create_homework_request.dart';
import '../data/model/edit_homework_request.dart';
import '../data/repo/homework_repo.dart';
import '../../teacher_courses/data/models/teacher_courses.dart';
import 'homework_states.dart';

class HomeworkCubit extends Cubit<HomeworkStates> {
  final HomeworkRepo _repo;

  HomeworkCubit(this._repo) : super(const HomeworkStates.initial());

  List<HomeworkItemModel> homeworkList = [];
  HomeworkDetailModel? homeworkDetail;
  List<TeacherCoursesModel> availableCourses = [];

  // ─────────────── Homework Courses ───────────────

  Future<void> getHomeworkCourses({String? subjectId}) async {
    availableCourses.clear();
    emit(const HomeworkStates.loading());

    try {
      final response = await _repo.getHomeworkCourses(subjectId: subjectId, useMock: false);
      response.when(
        success: (data) {
          var courses = data ?? [];
          // Defensive scoping: the backend `my-courses` endpoint currently
          // ignores the `subjectId` filter and returns every course the teacher
          // owns, so a course from another subject can leak into the picker.
          // Filter client-side until the backend honors the filter. Harmless
          // once it does (all rows already match).
          if (subjectId != null && subjectId.isNotEmpty) {
            courses = courses.where((c) => c.subjectId == subjectId).toList();
          }
          availableCourses = courses;
          emit(HomeworkStates.success(availableCourses));
        },
        failure: (error) {
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  /// Resolves the real set of courses an assignment belongs to.
  ///
  /// The list shown to the teacher is usually scoped to a single course, so the
  /// in-memory [homeworkList] only holds one course per assignment. To decide
  /// whether editing should offer "current course vs all courses", we query the
  /// unscoped assignments list (one row per course-assignment) and group by
  /// [assignmentId]. Intentionally does NOT emit states so it won't disturb the
  /// currently displayed list.
  Future<List<TeacherCoursesModel>> getAssignmentCourses(String assignmentId) async {
    try {
      final response = await _repo.getCourseAssignments(
        courseId: null,
        pageNumber: 1,
        pageSize: 100,
      );
      return response.when(
        success: (data) {
          final seen = <String>{};
          final courses = <TeacherCoursesModel>[];
          for (final h in data?.items ?? const []) {
            if (h.assignmentId == assignmentId &&
                h.courseId != null &&
                h.courseName != null &&
                seen.add(h.courseId!)) {
              courses.add(TeacherCoursesModel(id: h.courseId, name: h.courseName!));
            }
          }
          return courses;
        },
        failure: (_) => <TeacherCoursesModel>[],
      );
    } catch (_) {
      return <TeacherCoursesModel>[];
    }
  }

  // ─────────────── Homework List ───────────────

  int currentPage = 0;
  int currentPageSize = 20;
  bool hasMore = true;
  bool isLoadingMore = false;

  String? lastFetchedCourseId;

  /// The status the list is currently narrowed to, or null for all of them.
  ///
  /// Held here rather than in the screen because every later page has to repeat
  /// it: filtering the pages after they arrived meant a page of 20 could
  /// contribute one row, so a filtered list looked empty or stopped short even
  /// though the server had plenty more.
  ///
  /// Shared by both tabs — the archive tab shows the same filter — and re-read
  /// by [refreshHomework], so an archive/restore does not silently widen the
  /// list back to everything.
  HomeworkStatus? statusFilter;

  /// The status priority the server orders by, e.g. "sent,upcoming,draft".
  ///
  /// Alongside [statusFilter] and for the same reason: sorting the pages
  /// already fetched only ordered part of the set, so the list reshuffled as
  /// later pages landed. The screen seeds this from its own default before the
  /// first fetch, so what the sort sheet shows and what the server does agree
  /// from the start.
  String? sortBy;

  /// Applies [order] and reloads both tabs from page one.
  Future<void> setSortBy(String? order) async {
    if (sortBy == order) return;
    sortBy = order;
    await Future.wait([
      getHomeworkList(courseId: lastFetchedCourseId),
      getArchivedHomeworkList(courseId: lastFetchedArchivedCourseId),
    ]);
  }

  /// Applies [status] (null clears it) and reloads both tabs from page one.
  Future<void> setStatusFilter(HomeworkStatus? status) async {
    if (statusFilter == status) return;
    statusFilter = status;
    await Future.wait([
      getHomeworkList(courseId: lastFetchedCourseId),
      getArchivedHomeworkList(courseId: lastFetchedArchivedCourseId),
    ]);
  }

  /// Silently refreshes both active and archived homework using their last known course filters.
  Future<void> refreshHomework() async {
    getHomeworkList(courseId: lastFetchedCourseId, isSilent: true);
    getArchivedHomeworkList(courseId: lastFetchedArchivedCourseId, isSilent: true);
  }

  Future<void> getHomeworkList({String? courseId, bool isSilent = false}) async {
    lastFetchedCourseId = courseId;
    currentPage = 0;
    currentPageSize = 20;
    hasMore = true;
    isLoadingMore = false;
    if (!isSilent) {
      homeworkList.clear();
      emit(const HomeworkStates.loading());
    }

    try {
      final response = await _repo.getCourseAssignments(
        courseId: courseId,
        pageNumber: 1,
        pageSize: currentPageSize,
        isArchived: false,
        status: statusFilter?.query,
        sortBy: sortBy,
      );
      response.when(
        success: (data) {
          homeworkList = data?.items ?? [];
          currentPage = data?.page ?? 1;
          currentPageSize = data?.pageSize ?? currentPageSize;
          hasMore = data?.hasNextPage ?? false;
          if (!isClosed) emit(HomeworkStates.success(homeworkList));
        },
        failure: (error) {
          if (!isClosed) emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      if (!isClosed) emit(HomeworkStates.error(message: e.toString()));
    }
  }

  Future<void> loadMoreHomework({String? courseId}) async {
    if (isLoadingMore || !hasMore) return;

    isLoadingMore = true;
    emit(const HomeworkStates.loadingMore());

    try {
      final nextPage = currentPage + 1;
      final response = await _repo.getCourseAssignments(
        courseId: courseId ?? lastFetchedCourseId,
        pageNumber: nextPage,
        pageSize: currentPageSize,
        isArchived: false,
        status: statusFilter?.query,
        sortBy: sortBy,
      );
      
      response.when(
        success: (data) {
          if (data != null && data.items != null && data.items!.isNotEmpty) {
            homeworkList.addAll(data.items!);
          }
          currentPage = data?.page ?? nextPage;
          currentPageSize = data?.pageSize ?? currentPageSize;
          hasMore = data?.hasNextPage ?? false;
          isLoadingMore = false;
          emit(HomeworkStates.success(homeworkList));
        },
        failure: (error) {
          isLoadingMore = false;
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      isLoadingMore = false;
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  // ─────────────── Archived Homework List ───────────────

  List<HomeworkItemModel> archivedHomeworkList = [];
  int archivedCurrentPage = 0;
  int archivedCurrentPageSize = 20;
  bool archivedHasMore = true;
  bool archivedIsLoadingMore = false;

  String? lastFetchedArchivedCourseId;

  Future<void> getArchivedHomeworkList({String? courseId, bool isSilent = false}) async {
    lastFetchedArchivedCourseId = courseId;
    archivedCurrentPage = 0;
    archivedCurrentPageSize = 20;
    archivedHasMore = true;
    archivedIsLoadingMore = false;
    if (!isSilent) {
      archivedHomeworkList.clear();
      emit(const HomeworkStates.loading());
    }

    try {
      final response = await _repo.getCourseAssignments(
        courseId: courseId,
        pageNumber: 1,
        pageSize: archivedCurrentPageSize,
        isArchived: true,
        status: statusFilter?.query,
        sortBy: sortBy,
      );
      response.when(
        success: (data) {
          archivedHomeworkList = data?.items ?? [];
          archivedCurrentPage = data?.page ?? 1;
          archivedCurrentPageSize = data?.pageSize ?? archivedCurrentPageSize;
          archivedHasMore = data?.hasNextPage ?? false;
          if (!isClosed) emit(HomeworkStates.success(archivedHomeworkList));
        },
        failure: (error) {
          if (!isClosed) emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      if (!isClosed) emit(HomeworkStates.error(message: e.toString()));
    }
  }

  Future<void> loadMoreArchivedHomework({String? courseId}) async {
    if (archivedIsLoadingMore || !archivedHasMore) return;

    archivedIsLoadingMore = true;
    emit(const HomeworkStates.loadingMore());

    try {
      final nextPage = archivedCurrentPage + 1;
      final response = await _repo.getCourseAssignments(
        courseId: courseId ?? lastFetchedArchivedCourseId,
        pageNumber: nextPage,
        pageSize: archivedCurrentPageSize,
        isArchived: true,
        status: statusFilter?.query,
        sortBy: sortBy,
      );
      
      response.when(
        success: (data) {
          if (data != null && data.items != null && data.items!.isNotEmpty) {
            archivedHomeworkList.addAll(data.items!);
          }
          archivedCurrentPage = data?.page ?? nextPage;
          archivedCurrentPageSize = data?.pageSize ?? archivedCurrentPageSize;
          archivedHasMore = data?.hasNextPage ?? false;
          archivedIsLoadingMore = false;
          emit(HomeworkStates.success(archivedHomeworkList));
        },
        failure: (error) {
          archivedIsLoadingMore = false;
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      archivedIsLoadingMore = false;
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  // ─────────────── Homework Details ───────────────

  Future<void> getHomeworkDetails({required String homeworkId}) async {
    homeworkDetail = null;
    emit(const HomeworkStates.loading());

    try {
      final response =
          await _repo.getHomeworkDetails(homeworkId: homeworkId);
      response.when(
        success: (data) {
          homeworkDetail = data;
          emit(HomeworkStates.success(data));
        },
        failure: (error) {
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  // ─────────────── Homework Students ───────────────

  List<StudentHomeworkModel>? homeworkStudents;

  Future<void> getHomeworkStudents({required String courseAssignmentId}) async {
    homeworkStudents = null;
    emit(const HomeworkStates.loading());

    try {
      final response = await _repo.getHomeworkStudents(courseAssignmentId: courseAssignmentId);
      response.when(
        success: (data) {
          homeworkStudents = data?.students ?? [];
          emit(HomeworkStates.success(homeworkStudents));
        },
        failure: (error) {
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  // ─────────────── Create Homework ───────────────

  Future<void> createHomework(CreateHomeworkRequest request) async {
    emit(const HomeworkStates.loading());

    try {
      final response = await _repo.createHomework(request);
      response.when(
        success: (data) {
          emit(const HomeworkStates.createSuccess());
        },
        failure: (error) {
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  // ─────────────── Edit Homework ───────────────

  Future<void> editHomework(String assignmentId, EditHomeworkRequest request) async {
    emit(const HomeworkStates.loading());

    try {
      final response = await _repo.editHomework(assignmentId, request);
      response.when(
        success: (data) {
          emit(const HomeworkStates.createSuccess()); // We can reuse createSuccess for edit success
        },
        failure: (error) {
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  // ─────────────── Resend Homework ───────────────

  Future<void> resendHomework(String assignmentId, CreateHomeworkRequest request) async {
    emit(const HomeworkStates.loading());

    try {
      final response = await _repo.resendHomework(assignmentId, request);
      response.when(
        success: (data) {
          emit(const HomeworkStates.createSuccess());
        },
        failure: (error) {
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      emit(HomeworkStates.error(message: e.toString()));
    }
  }

  // ─────────────── Archive Homework ───────────────

  /// Archives a homework (isArchived = true), then refetches the list so the
  /// active and archive tabs both reflect the change.
  Future<bool> archiveHomework(HomeworkItemModel homework) async {
    return await _updateArchiveState(homework, isArchived: true, isDeleted: false);
  }

  // ─────────────── Restore / Delete Homework ───────────────

  /// Restores an archived homework (isArchived = false), then refetches the list.
  Future<bool> restoreHomework(HomeworkItemModel homework) async {
    return await _updateArchiveState(homework, isArchived: false, isDeleted: false);
  }

  /// Soft-deletes a homework (isDeleted = true), then refetches the list.
  Future<bool> deleteHomework(HomeworkItemModel homework) async {
    return await _updateArchiveState(homework, isArchived: homework.isArchived ?? false, isDeleted: true);
  }

  Future<bool> _updateArchiveState(
    HomeworkItemModel homework, {
    required bool isArchived,
    required bool isDeleted,
  }) async {
    if (homework.assignmentId == null) return false;
    
    bool success = false;

    try {
      // startDate is intentionally omitted: the edit endpoint rejects a past
      // startDate, and restore/delete must not change the schedule.
      final request = EditHomeworkRequest(
        name: homework.name ?? '',
        description: homework.description ?? '',
        courseId: homework.courseId,
        numberOfDays: homework.numberOfDays ?? homework.remainingDays,
        isDraft: homework.isDraft ?? false,
        isArchived: isArchived,
        isDeleted: isDeleted,
      );

      final response = await _repo.editHomework(homework.assignmentId!, request);
      response.when(
        success: (data) {
          success = true;
          // Both lists move: the assignment leaves one tab and joins the other,
          // so refetching only the active one left the archive tab — and its
          // count — showing the state from before the action.
          refreshHomework();
        },
        failure: (error) {
          emit(HomeworkStates.error(message: error.displayMessage));
        },
      );
    } catch (e) {
      emit(HomeworkStates.error(message: e.toString()));
    }
    return success;
  }
}
