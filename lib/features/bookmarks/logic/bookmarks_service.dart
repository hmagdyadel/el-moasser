import '../data/model/bookmarks_response.dart';

class BookmarksService {
  /// Normalize Arabic text for search
  static String normalizeArabic(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '');
  }

  /// Search items by title (locally)
  static BookmarksResponse? searchItems(BookmarksResponse? data, String query) {
    if (data == null || query.trim().isEmpty) return data;

    final normalizedQuery = normalizeArabic(query.trim().toLowerCase());

    return BookmarksResponse(
      assessments: _searchSubjects(data.assessments, normalizedQuery),
      videos: _searchSubjects(data.videos, normalizedQuery),
      attachments: _searchSubjects(data.attachments, normalizedQuery),
      interactiveElements: _searchSubjects(
        data.interactiveElements,
        normalizedQuery,
      ),
      dictionary: _searchSubjects(data.dictionary, normalizedQuery),
    );
  }

  static List<LearningObjectSubject>? _searchSubjects(
    List<LearningObjectSubject>? subjects,
    String query,
  ) {
    if (subjects == null) return null;

    final filtered = subjects
        .map((subject) {
          final matchedItems = (subject.items ?? [])
              .where(
                (item) => normalizeArabic(
                  (item.title ?? '').toLowerCase(),
                ).contains(query),
              )
              .toList();

          if (matchedItems.isEmpty) return null;

          return LearningObjectSubject(
            subjectId: subject.subjectId,
            subjectName: subject.subjectName,
            subjectIcon: subject.subjectIcon,
            items: matchedItems,
          );
        })
        .whereType<LearningObjectSubject>()
        .toList();

    return filtered.isEmpty ? null : filtered;
  }

  /// Apply subject filter to response data
  static BookmarksResponse applySubjectFilter(
    BookmarksResponse? data,
    List<String> selectedSubjectIds,
  ) {
    if (data == null || selectedSubjectIds.isEmpty) {
      return data ?? BookmarksResponse();
    }

    final filterSet = selectedSubjectIds.toSet();

    return BookmarksResponse(
      assessments: _filterSubjects(data.assessments, filterSet),
      videos: _filterSubjects(data.videos, filterSet),
      attachments: _filterSubjects(data.attachments, filterSet),
      interactiveElements: _filterSubjects(data.interactiveElements, filterSet),
      dictionary: _filterSubjects(data.dictionary, filterSet),
    );
  }

  static List<LearningObjectSubject>? _filterSubjects(
    List<LearningObjectSubject>? subjects,
    Set<String> filterSet,
  ) {
    if (subjects == null) return null;
    return subjects
        .where((s) => filterSet.contains(s.subjectId ?? ''))
        .toList();
  }

  /// Extract all unique subject IDs and names from response
  static List<({String id, String name})> extractSubjects(
    BookmarksResponse? data,
  ) {
    if (data == null) {
      return [];
    }

    final Map<String, String> subjects = {};

    void addFromList(List<LearningObjectSubject>? list) {
      if (list == null) return;
      for (var s in list) {
        if (s.subjectId != null && s.subjectName != null) {
          subjects[s.subjectId!] = s.subjectName!;
        }
      }
    }

    addFromList(data.assessments);
    addFromList(data.videos);
    addFromList(data.attachments);
    addFromList(data.interactiveElements);
    addFromList(data.dictionary);

    return subjects.entries.map((e) => (id: e.key, name: e.value)).toList();
  }
}
