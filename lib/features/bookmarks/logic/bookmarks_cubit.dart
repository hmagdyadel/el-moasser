import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import '../data/model/bookmarks_response.dart';
import '../data/repo/bookmarks_repo.dart';
import '../logic/bookmarks_service.dart';
import 'bookmarks_states.dart';

class BookmarksCubit extends Cubit<BookmarksStates> {
  final BookmarksRepo _repo;

  // Data sources
  BookmarksResponse? _fullData;
  BookmarksResponse? _searchData;
  List<String> _selectedSubjectIds = [];
  String _currentSearchQuery = '';

  BookmarksCubit(this._repo) : super(const BookmarksStates.initial());

  /// Get current displayable data (search + subject filter applied on top of
  /// the full unfiltered data).
  BookmarksResponse? get currentData {
    var source = _fullData;

    if (_currentSearchQuery.isNotEmpty) {
      source = BookmarksService.searchItems(source, _currentSearchQuery);
    }

    if (_selectedSubjectIds.isNotEmpty) {
      source = BookmarksService.applySubjectFilter(source, _selectedSubjectIds);
    }

    return source;
  }

  bool get hasSearchQuery => _currentSearchQuery.isNotEmpty;
  bool get hasActiveFilter => _selectedSubjectIds.isNotEmpty;
  bool get hasSearchOrFilter => hasSearchQuery || hasActiveFilter;

  String get currentSearchQuery => _currentSearchQuery;

  /// Always derived from the full unfiltered data so the filter sheet always
  /// shows every available subject regardless of the current active filter.
  List<({String id, String name})> get availableSubjects {
    return BookmarksService.extractSubjects(_fullData);
  }

  List<String> get selectedSubjectIds => _selectedSubjectIds;

  // ---------------------------------------------------------------------------
  // Fetch
  // ---------------------------------------------------------------------------

  Future<void> getBookmarks() async {
    try {
      emit(const BookmarksStates.loading());
      final response = await _repo.getBookmarks();

      response.when(
        success: (data) {
          _fullData = data;

          _selectedSubjectIds = [];

          if (data == null) {
            emit(const BookmarksStates.emptyInput());
            return;
          }
          emit(BookmarksStates.success(data));
        },
        failure: (error) {
          emit(BookmarksStates.error(message: error.errorMessage ?? ''));
        },
      );
    } catch (e) {
      emit(BookmarksStates.error(message: e.toString()));
    }
  }

  // ---------------------------------------------------------------------------
  // Search
  // ---------------------------------------------------------------------------

  void searchBookmarks(String query) {
    _currentSearchQuery = query.trim();
    _emitCurrentData();
  }

  void clearSearch() {
    _currentSearchQuery = '';
    _emitCurrentData();
  }

  // ---------------------------------------------------------------------------
  // Filter
  // ---------------------------------------------------------------------------

  void applySubjectFilter(List<String> subjectIds) {
    _selectedSubjectIds = subjectIds;
    _emitCurrentData();
  }

  void resetSubjectFilter() {
    _selectedSubjectIds = [];
    _emitCurrentData();
  }

  // ---------------------------------------------------------------------------
  // Bookmark toggle
  // ---------------------------------------------------------------------------

  Future<bool> removeBookmark(String itemId) async {
    if (_fullData == null) return false;

    final snapshot = _fullData!;

    final updated = BookmarksResponse(
      attachments: _removeItem(snapshot.attachments, itemId),
      dictionary: _removeItem(snapshot.dictionary, itemId),
      videos: _removeItem(snapshot.videos, itemId),
      interactiveElements: _removeItem(snapshot.interactiveElements, itemId),
      assessments: _removeItem(snapshot.assessments, itemId),
    );

    _fullData = updated;
    if (_searchData != null) {
      _searchData = BookmarksResponse(
        attachments: _removeItem(_searchData!.attachments, itemId),
        dictionary: _removeItem(_searchData!.dictionary, itemId),
        videos: _removeItem(_searchData!.videos, itemId),
        interactiveElements:
        _removeItem(_searchData!.interactiveElements, itemId),
        assessments: _removeItem(_searchData!.assessments, itemId),
      );
    }

    _emitCurrentData();

    try {
      final success = await _repo.toggleBookmark(itemId);
      if (!success) {
        _fullData = snapshot;
        _emitCurrentData();
      }
      return success;
    } catch (_) {
      _fullData = snapshot;
      _emitCurrentData();
      return false;
    }
  }

  List<LearningObjectSubject>? _removeItem(
      List<LearningObjectSubject>? subjects,
      String itemId,
      ) {
    if (subjects == null) return null;
    return subjects
        .map(
          (subject) => LearningObjectSubject(
        subjectId: subject.subjectId,
        subjectName: subject.subjectName,
        subjectIcon: subject.subjectIcon,
        items: subject.items
            ?.where((item) => item.id != itemId)
            .toList(),
      ),
    )
        .where((subject) => subject.items?.isNotEmpty ?? false)
        .toList();
  }

  // ---------------------------------------------------------------------------
  // Learning object data
  // ---------------------------------------------------------------------------

  Future<LearningObjectModel?> getLoData(String id) async {
    emit(BookmarksStates.loLoading(id));

    final result = await _repo.getLoData(id);
    return result.when(
      success: (data) {
        // Restore the current visible data after the LO fetch completes.
        _emitCurrentData();
        return data;
      },
      failure: (_) {
        emit(BookmarksStates.loError(id));
        return null;
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  void _emitCurrentData() {
    final displayData = currentData;

    /// 🔥 CASE 1: Searching but no results
    if (_currentSearchQuery.isNotEmpty &&
        (displayData == null || _isDataEmpty(displayData))) {
      emit(const BookmarksStates.emptySearch());
      return;
    }

    /// 🔥 CASE 2: No bookmarks at all
    if (displayData == null || _isDataEmpty(displayData)) {
      emit(const BookmarksStates.emptyInput());
      return;
    }

    /// ✅ Normal case
    emit(BookmarksStates.success(displayData));
  }

  bool _isDataEmpty(BookmarksResponse data) {
    return (data.assessments?.isEmpty ?? true) &&
        (data.videos?.isEmpty ?? true) &&
        (data.attachments?.isEmpty ?? true) &&
        (data.interactiveElements?.isEmpty ?? true) &&
        (data.dictionary?.isEmpty ?? true);
  }
}