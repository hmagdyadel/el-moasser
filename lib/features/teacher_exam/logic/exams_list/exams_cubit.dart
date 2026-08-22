import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';

import '../../data/model/exam_details_response.dart';
import '../../data/model/exams_response.dart';
import '../../data/repo/exams_repo.dart';
import 'exams_state.dart';

class ExamsCubit extends Cubit<ExamsStates> {
  final ExamsRepo _examsRepo;

  ExamsCubit(this._examsRepo) : super(const ExamsStates.initial());

  int pageNumber = 0;
  int pageSize = 20;
  bool hasReachedMax = false;
  bool isLoadingMore = false;
  String? _lastCourseId;

  bool get hasMore => !hasReachedMax;

  List<ExamModel> exams = [];

  /// Active exams (fetched with isArchived=false).
  List<ExamModel> get activeExams => exams;

  /// Archived exams (fetched separately with isArchived=true).
  List<ExamModel> archivedExams = [];

  /// courseQuizIds known to be archived for the current course. The active
  /// endpoint (`?courseId=…&isArchived=false`) wrongly returns archived items,
  /// and archived drafts keep `status:"draft"` (so a status check can't catch
  /// them). We subtract these ids as a second line of defense.
  Set<String> _archivedQuizIds = {};

  /// The bucket the list is narrowed to ("sent", "scheduled", "readytosend"),
  /// or null for all of them.
  ///
  /// Held here rather than in the screen because every later page has to repeat
  /// it: filtering pages after they arrived meant a page of 20 could contribute
  /// one row, so a filtered list looked empty or stopped short while the server
  /// still had matches. Shared by both tabs, and re-read by [refreshExams] so
  /// an archive or delete does not widen the list back to everything.
  String? statusFilter;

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
      getAllExams(courseId: _lastCourseId),
      getArchivedExams(courseId: _lastArchivedCourseId),
    ]);
  }

  /// Applies [status] (null clears it) and reloads both tabs from page one.
  Future<void> setStatusFilter(String? status) async {
    if (statusFilter == status) return;
    statusFilter = status;
    await Future.wait([
      getAllExams(courseId: _lastCourseId),
      getArchivedExams(courseId: _lastArchivedCourseId),
    ]);
  }

  Future<void> getAllExams({
    String? courseId,
    bool isLoadMore = false,
    bool isSilent = false,
  }) async {
    if (isLoadingMore) return;

    if (!isLoadMore) {
      _lastCourseId = courseId;

      pageNumber = 0;
      pageSize = 20;
      hasReachedMax = false;
      isLoadingMore = false;
      if (!isSilent) {
        exams.clear();
        emit(const ExamsStates.loading());
      }
      // Refresh the archived-id set. Only meaningful for the course-scoped
      // screen — the global list already filters archived server side.
      _archivedQuizIds = courseId != null ? await _fetchArchivedQuizIds() : {};
    } else {
      isLoadingMore = true;

      emit(const ExamsStates.loaded());
    }

    final nextPage = pageNumber + 1;

    final result = await _examsRepo.getAllExams(
      pageNumber: nextPage,
      courseId: _lastCourseId,
      pageSize: pageSize,
      isArchived: false,
      status: ExamModel.queryFor(statusFilter),
      sortBy: sortBy,
    );

    result.when(
      success: (data) {
        isLoadingMore = false;

        final rawExams = data?.items ?? [];

        // Use the pagination data from the response to track pages and size
        pageNumber = data?.pageNumber ?? nextPage;
        pageSize = data?.pageSize ?? pageSize;

        // If we've fetched all items according to totalCount, or the returned items are empty, stop
        final totalCount = data?.totalCount ?? 0;
        if (rawExams.isEmpty || (pageNumber * pageSize) >= totalCount) {
          hasReachedMax = true;
        }

        // The active list must never show archived quizzes. The server ignores
        // isArchived=false here, so we filter twice: by status, and by the
        // archived courseQuizId set (which also catches archived drafts).
        final activeItems = rawExams.where((e) {
          if ((e.status ?? '').toLowerCase() == 'archived') return false;
          if (e.courseQuizId != null &&
              _archivedQuizIds.contains(e.courseQuizId)) {
            return false;
          }
          return true;
        }).toList();
        if (isLoadMore) {
          exams = List.of(exams)..addAll(activeItems);
        } else {
          exams = List<ExamModel>.from(activeItems);
        }

        if (!isClosed) emit(ExamsStates.success(exams));
      },
      failure: (error) {
        isLoadingMore = false;
        if (!isClosed) {
          emit(ExamsStates.error(message: error.errorMessage ?? 'حدث خطأ ما'));
        }
      },
    );
  }

  /// Silently refreshes both active and archived exams using their last known course filters.
  Future<void> refreshExams() async {
    getAllExams(courseId: _lastCourseId, isSilent: true);
    getArchivedExams(courseId: _lastArchivedCourseId, isSilent: true);
  }

  /// Returns the courseQuizIds of every archived quiz, used to subtract
  /// archived items the active endpoint wrongly returns (including archived
  /// drafts that keep status:"draft"). Does not emit any state.
  ///
  /// NOTE: the course-scoped archived call (`?courseId=…&isArchived=true`) is
  /// broken server-side — it returns an empty list — so we query the GLOBAL
  /// archived list (which works) and rely on courseQuizIds being globally
  /// unique. Paginates so nothing past the first page is missed.
  Future<Set<String>> _fetchArchivedQuizIds() async {
    final ids = <String>{};
    const size = 100;
    var page = 1;
    while (true) {
      final result = await _examsRepo.getAllExams(
        pageNumber: page,
        courseId: null,
        pageSize: size,
        isArchived: true,
      );
      final items = result.when(
        success: (data) => data?.items ?? <ExamModel>[],
        failure: (_) => <ExamModel>[],
      );
      ids.addAll(items.map((e) => e.courseQuizId).whereType<String>());
      if (items.length < size) break;
      page++;
    }
    return ids;
  }

  // ─────────────── Archived Exams ───────────────

  int _archivedPageNumber = 0;
  int _archivedPageSize = 20;
  bool archivedIsLoadingMore = false;
  bool _archivedHasReachedMax = false;
  String? _lastArchivedCourseId;

  Future<void> getArchivedExams({
    String? courseId,
    bool isLoadMore = false,
    bool isSilent = false,
  }) async {
    if (archivedIsLoadingMore || (isLoadMore && _archivedHasReachedMax)) return;

    if (!isLoadMore) {
      _lastArchivedCourseId = courseId;
      _archivedPageNumber = 0;
      _archivedPageSize = 20;
      archivedIsLoadingMore = false;
      _archivedHasReachedMax = false;
      if (!isSilent) {
        archivedExams.clear();
        emit(const ExamsStates.loading());
      }
    } else {
      archivedIsLoadingMore = true;
      emit(const ExamsStates.loaded());
    }

    final nextPage = _archivedPageNumber + 1;

    final result = await _examsRepo.getAllExams(
      pageNumber: nextPage,
      courseId: _lastArchivedCourseId,
      pageSize: _archivedPageSize,
      isArchived: true,
      status: ExamModel.queryFor(statusFilter),
      sortBy: sortBy,
    );

    result.when(
      success: (data) {
        archivedIsLoadingMore = false;
        final rawExams = data?.items ?? [];

        // Use the pagination data from the response to track pages and size
        _archivedPageNumber = data?.pageNumber ?? nextPage;
        _archivedPageSize = data?.pageSize ?? _archivedPageSize;

        // If we've fetched all items according to totalCount, or the returned items are empty, stop
        final totalCount = data?.totalCount ?? 0;
        if (rawExams.isEmpty ||
            (_archivedPageNumber * _archivedPageSize) >= totalCount) {
          _archivedHasReachedMax = true;
        }

        if (isLoadMore) {
          archivedExams = List.of(archivedExams)..addAll(rawExams);
        } else {
          archivedExams = List<ExamModel>.from(rawExams);
        }
        if (!isClosed) emit(ExamsStates.success(archivedExams));
      },
      failure: (error) {
        archivedIsLoadingMore = false;
        if (!isClosed) {
          emit(ExamsStates.error(message: error.errorMessage ?? 'حدث خطأ ما'));
        }
      },
    );
  }

  Future<bool> archiveQuiz({
    required String courseQuiz,
    required bool willArchived,
    String? courseId,
  }) async {
    bool success = false;
    try {
      final response = await _examsRepo.archiveQuiz(courseQuiz, {
        'isArchived': willArchived,
      });
      response.when(
        success: (data) {
          success = true;
          // Preserve the course context of the currently-loaded list. If the
          // caller doesn't pass courseId, fall back to the last-used one so the
          // silent refresh doesn't drop the courseId filter and switch to the
          // global list (which returns one row per distribution → duplicates).
          getAllExams(courseId: courseId ?? _lastCourseId, isSilent: true);
          getArchivedExams(
            courseId: courseId ?? _lastArchivedCourseId,
            isSilent: true,
          );
        },
        failure: (error) {
          emit(ExamsStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(ExamsStates.error(message: e.toString()));
    }
    return success;
  }

  // ─────────────── Exam Details ───────────────

  ExamDetailsModel? examDetails;

  Future<void> getExamDetails(String quizId) async {
    emit(const ExamsStates.detailsLoading());
    final result = await _examsRepo.getExamDetails(quizId);
    result.when(
      success: (data) {
        if (data == null) {
          if (!isClosed) emit(const ExamsStates.error(message: ""));
          return;
        }
        examDetails = data;
        if (!isClosed) emit(ExamsStates.detailsLoaded(data));
      },
      failure: (error) {
        if (!isClosed) {
          emit(ExamsStates.error(message: error.errorMessage ?? ""));
        }
      },
    );
  }

  // ─────────────── Update Quiz ───────────────

  Future<void> updateQuiz({
    required String quizId,
    required Map<String, dynamic> body,
  }) async {
    emit(const ExamsStates.loading());

    try {
      final response = await _examsRepo.updateQuiz(quizId, body);
      response.when(
        success: (data) {
          emit(const ExamsStates.createSuccess());
        },
        failure: (error) {
          emit(ExamsStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(ExamsStates.error(message: e.toString()));
    }
  }

  // ─────────────── Delete Quiz ───────────────

  Future<bool> deleteQuiz({
    required String courseQuizId,
    String? courseId,
  }) async {
    // Removed loading state to make deletion silent in the UI
    bool success = false;
    try {
      final response = await _examsRepo.deleteQuiz(courseQuizId);
      response.when(
        success: (data) {
          success = true;
          // Preserve the course context (see archiveQuiz) so deletion's silent
          // refresh keeps the courseId filter instead of loading the global list.
          getAllExams(courseId: courseId ?? _lastCourseId, isSilent: true);
          getArchivedExams(
            courseId: courseId ?? _lastArchivedCourseId,
            isSilent: true,
          );
        },
        failure: (error) {
          emit(ExamsStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(ExamsStates.error(message: e.toString()));
    }
    return success;
  }

  // ─────────────── Resend Quiz ───────────────

  Future<void> resendQuiz({
    required String quizId,
    required Map<String, dynamic> body,
  }) async {
    emit(const ExamsStates.loading());

    try {
      final response = await _examsRepo.resendQuiz(quizId, body);
      response.when(
        success: (data) {
          emit(const ExamsStates.createSuccess());
        },
        failure: (error) {
          emit(ExamsStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(ExamsStates.error(message: e.toString()));
    }
  }
}
