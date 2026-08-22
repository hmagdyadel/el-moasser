import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/core/theming/widgets/safe_image_widget.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import '../data/repos/los_library_repo.dart';
import 'los_library_state.dart';

class LosLibraryCubit extends Cubit<LosLibraryState> {
  final LosLibraryRepo _losLibraryRepo;
  int _currentPage = 1;
  final int _pageSize = 20;
  String _searchQuery = "";

  /// The active keyword, sent to the backend as the `search` query parameter.
  ///
  /// Search used to filter the already-loaded list on the client, which only
  /// ever saw the pages fetched so far. On the "All" tab that is 20 items out
  /// of the whole library, so a keyword matching anything further down returned
  /// nothing, while the same keyword inside a narrower type tab hit a page that
  /// happened to contain the match. The backend searches the full set instead.
  String? get _searchParam => _searchQuery.isEmpty ? null : _searchQuery;

  /// Re-queries the library for [query]. Every cached type chip is dropped,
  /// since their results were fetched under the previous keyword.
  Future<void> search(String query) {
    final trimmed = query.trim();
    if (trimmed == _searchQuery) return Future.value();
    _searchQuery = trimmed;
    return fetchLearningObjects(
      termId: _currentTermId,
      gradeId: _currentGradeId,
      subjectId: _currentSubjectId,
      typeId: _currentTypeId,
    );
  }

  bool _isFetching = false;
  List<LearningObjectModel> _allLearningObjects = [];
  // Per-chip snapshot of loaded results. Switching a type filter chip cached
  // its list, page and pagination flags here, so returning to a previously
  // visited chip restores exactly what the user was looking at (including
  // paginated/located items) instead of re-fetching page 1 and dropping them.
  // Keyed by typeId; the null key holds the "All" chip.
  final Map<String?, _TypeCache> _typeCache = {};
  String? _currentTermId;
  String? get currentTermId => _currentTermId;
  String? _currentGradeId;
  String? get currentGradeId => _currentGradeId;
  String? _currentSubjectId;
  String? get currentSubjectId => _currentSubjectId;
  String? _currentTypeId;
  String? get currentTypeId => _currentTypeId;
  // Cache the type list from the API so the filter chips keep their ids even if
  // a filtered response comes back without the learningObjectTypes array.
  List<LosType> _cachedTypes = [];

  /// Types already discovered from previous responses. Exposed so the filter
  /// chips can stay visible (and keep the selected one highlighted) while a
  /// filtered re-fetch is loading, instead of collapsing into skeletons.
  List<LosType> get cachedTypes => _cachedTypes;

  int get appliedFiltersCount {
    int count = 0;
    // Grade is a real filter for teachers; for students it's fixed to their
    // profile grade, so it shouldn't be counted.
    final isTeacher =
        UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
    if (isTeacher && _currentGradeId != null) count++;
    // Term is not counted: it always carries a default value (from the user's
    // context / the applied subject), so counting it would light up the filter
    // badge even when the user hasn't chosen anything. Only subject is an
    // optional filter that starts empty.
    if (_currentSubjectId != null) count++;
    return count;
  }

  LosLibraryCubit(this._losLibraryRepo) : super(const LosLibraryState.initial());

  /// Fetches the full learning object by id so navigation carries complete data
  /// (chapters, seek settings, resume position) that the paginated list omits.
  /// Intentionally does NOT emit — must not disturb the grid's list state.
  Future<LearningObjectModel?> getLoData(String id) async {
    final result = await _losLibraryRepo.getLoData(id);
    return result.when(
      success: (data) => data,
      failure: (_) => null,
    );
  }

  Future<void> fetchLearningObjects({
    String? termId,
    String? gradeId,
    String? subjectId,
    String? typeId,
    // A fresh fetch normally invalidates every cached chip, because a changed
    // grade/term/subject (or a pull-to-refresh) means each type's data is now
    // stale. Type-chip switches pass false so sibling chips keep their caches.
    bool resetCache = true,
  }) async {
    if (resetCache) _typeCache.clear();
    _currentPage = 1;
    _isFetching = true;
    final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
    _currentTermId = termId;
    _currentGradeId = isTeacher ? gradeId : (gradeId ?? UserUtilities().userDataForActiveAccount?.gradeId);
    _currentSubjectId = subjectId;
    _currentTypeId = typeId;
    
    emit(const LosLibraryState.loading());
    
    final result = await _losLibraryRepo.getLearningObjects(
      pageNumber: _currentPage,
      pageSize: _pageSize,
      termId: _currentTermId,
      gradeId: _currentGradeId,
      subjectId: _currentSubjectId,
      typeId: _currentTypeId,
      search: _searchParam,
    );

    result.when(
      success: (data) async {
        final items = data?.learningObjectList ?? [];
        final totalCount = data?.totalCount ?? data?.totalCount ?? 0;
        final apiTypes = data?.learningObjectTypes ?? data?.learningObjectTypes ?? [];
        _accumulateTypes(apiTypes, items);

        await Future.wait(_cachedTypes.map((t) async {
          if (t.icon != null && !SafeImageWidget.isCached(t.icon!)) {
            await SafeImageWidget.preload(t.icon!);
          }
        }));

        _allLearningObjects = items;
        _isFetching = false;
        // The cubit is created per-visit to the library tab and closed when the
        // user switches away. If that happens mid-fetch, emitting now would throw
        // "Cannot emit new states after calling close", so bail out.
        if (isClosed) return;
        emit(LosLibraryState.success(
          items: List.of(_allLearningObjects),
          totalCount: totalCount,
          types: _cachedTypes,
          hasReachedMax: items.isEmpty,
        ));
      },
      failure: (errorHandler) {
        _isFetching = false;
        if (isClosed) return;
        emit(LosLibraryState.failure(errorHandler.errorMessage ?? 'Unknown error occurred'));
      },
    );
  }

  Future<void> changeTypeFilter(String? typeId) {
    if (typeId == _currentTypeId) return Future.value();

    // Snapshot the chip we're leaving so returning to it restores its results
    // instead of re-fetching page 1.
    _cacheCurrentType();

    final cached = _typeCache[typeId];
    if (cached != null) {
      _currentTypeId = typeId;
      _allLearningObjects = List.of(cached.items);
      _currentPage = cached.page;
      emit(LosLibraryState.success(
        items: List.of(_allLearningObjects),
        totalCount: cached.totalCount,
        types: _cachedTypes,
        hasReachedMax: cached.hasReachedMax,
      ));
      return Future.value();
    }

    // First visit to this chip — fetch it while keeping the other chips' caches.
    return fetchLearningObjects(
      termId: _currentTermId,
      gradeId: _currentGradeId,
      subjectId: _currentSubjectId,
      typeId: typeId,
      resetCache: false,
    );
  }

  /// Stores the currently displayed chip's list, page and pagination flags so a
  /// later return to it can be restored without a network round-trip. Only a
  /// loaded (success) list is worth caching.
  void _cacheCurrentType() {
    state.mapOrNull(
      success: (s) {
        _typeCache[_currentTypeId] = _TypeCache(
          items: List.of(_allLearningObjects),
          page: _currentPage,
          totalCount: s.totalCount,
          hasReachedMax: s.hasReachedMax,
        );
      },
    );
  }

  /// Re-fetches while keeping the currently applied filters (type/term/subject/
  /// grade), so refreshing doesn't snap the selected type chip back to "All".
  Future<void> refresh() {
    return fetchLearningObjects(
      termId: _currentTermId,
      gradeId: _currentGradeId,
      subjectId: _currentSubjectId,
      typeId: _currentTypeId,
    );
  }

  Future<void> loadMore() async {
    if (_isFetching) return;
    
    // Check if we've already reached the max based on the current state
    final hasReachedMax = state.maybeWhen(
      success: (items, totalCount, types, reachedMax, isPaginating) => reachedMax,
      orElse: () => false,
    );
    if (hasReachedMax) return;

    _isFetching = true;
    _currentPage++;

    final currentTotalCount = state.maybeWhen(
      success: (items, totalCount, types, reachedMax, isPaginating) => totalCount,
      orElse: () => 0,
    );
    final currentTypes = state.maybeWhen(
      success: (items, totalCount, types, reachedMax, isPaginating) => types,
      orElse: () => <LosType>[],
    );

    emit(LosLibraryState.success(
      items: List.of(_allLearningObjects),
      totalCount: currentTotalCount,
      types: currentTypes,
      isPaginating: true,
      hasReachedMax: false,
    ));

    // Ensure the loader is visible for at least a short duration on very fast connections
    await Future.delayed(const Duration(milliseconds: 300));

    final result = await _losLibraryRepo.getLearningObjects(
      pageNumber: _currentPage,
      pageSize: _pageSize,
      termId: _currentTermId,
      gradeId: _currentGradeId,
      subjectId: _currentSubjectId,
      typeId: _currentTypeId,
      search: _searchParam,
    );

    result.when(
      success: (data) {
        final newItems = data?.learningObjectList ?? [];
        final totalCount = data?.totalCount ?? data?.totalCount ?? currentTotalCount;
        final apiTypes = data?.learningObjectTypes ??[];
        _accumulateTypes(apiTypes, newItems);

        _allLearningObjects.addAll(newItems);
        _isFetching = false;
        if (isClosed) return;
        emit(LosLibraryState.success(
          items: List.of(_allLearningObjects),
          totalCount: totalCount,
          types: _cachedTypes,
          hasReachedMax: newItems.isEmpty,
          isPaginating: false,
        ));
      },
      failure: (errorHandler) {
        _isFetching = false;
        _currentPage--; // Revert page number on failure
        if (isClosed) return;
        // Emit success again but without isPaginating, since we don't want to lose the current list
        emit(LosLibraryState.success(
          items: List.of(_allLearningObjects),
          totalCount: currentTotalCount,
          types: currentTypes,
          hasReachedMax: false,
          isPaginating: false,
        ));
        // We could also emit a side-effect error here if we had an event channel
      },
    );
  }

  /// Builds the type list used by the filter chips. The API's top-level
  /// `learningObjectTypes` is always null, so the real ids come from each item's
  /// `type` field. We accumulate distinct types (by id) across every response so
  /// the chips keep their ids as the user browses/filters.
  void _accumulateTypes(List<LosType> apiTypes, List<LearningObjectModel> items) {
    final merged = <String, LosType>{
      for (final t in _cachedTypes)
        if (t.id != null) t.id!: t,
    };
    for (final t in apiTypes) {
      if (t.id != null) merged[t.id!] = t;
    }
    for (final item in items) {
      final type = item.type;
      if (type?.id != null) merged[type!.id!] = type;
    }
    _cachedTypes = merged.values.toList();
  }

  void toggleItemBookmarkLocally(String id, bool isBookmarked) {
    final index = _allLearningObjects.indexWhere((element) => element.id == id);
    if (index != -1) {
      final oldItem = _allLearningObjects[index];
      
      final newItem = oldItem.copyWith(isBookmarked: isBookmarked);

      _allLearningObjects[index] = newItem;
      
      final currentTotalCount = state.maybeWhen(
        success: (items, totalCount, types, reachedMax, isPaginating) => totalCount,
        orElse: () => 0,
      );
      final currentTypes = state.maybeWhen(
        success: (items, totalCount, types, reachedMax, isPaginating) => types,
        orElse: () => <LosType>[],
      );
      final reachedMax = state.maybeWhen(
        success: (items, totalCount, types, reachedMax, isPaginating) => reachedMax,
        orElse: () => false,
      );
      final isPaginating = state.maybeWhen(
        success: (items, totalCount, types, reachedMax, isPaginating) => isPaginating,
        orElse: () => false,
      );

      emit(LosLibraryState.success(
        items: List.of(_allLearningObjects),
        totalCount: currentTotalCount,
        types: currentTypes,
        hasReachedMax: reachedMax,
        isPaginating: isPaginating,
      ));
    }
  }
}

/// Cached state of a single type-filter chip: its accumulated (paginated) items
/// plus the paging cursor so a return to the chip resumes exactly where it was.
class _TypeCache {
  final List<LearningObjectModel> items;
  final int page;
  final int totalCount;
  final bool hasReachedMax;

  const _TypeCache({
    required this.items,
    required this.page,
    required this.totalCount,
    required this.hasReachedMax,
  });
}
