
import '../../subjects/data/model/subject_list_response.dart';
import '../data/models/library_response.dart';
import 'library_filter_state.dart';

class LibraryFilterHelper {
  static List<CourseGroup> filterGroups(
    List<CourseGroup> groups,
    LibraryFilterState filters,
  ) {
    return groups
        .map((group) => _filterGroup(group, filters))
        .whereType<CourseGroup>()
        .toList();
  }

  static CourseGroup? _filterGroup(
    CourseGroup group,
    LibraryFilterState filters,
  ) {
    // Filter by grade
    if (filters.gradeValue != null &&
        filters.gradeValue!.isNotEmpty &&
        group.gradeId != filters.gradeValue) {
      return null;
    }

    var subjects = _filterSubjects(group.subjects ?? [], filters);

    if (subjects.isEmpty) return null;

    return CourseGroup(
      gradeId: group.gradeId,
      gradeName: group.gradeName,
      educationTypeId: group.educationTypeId,
      educationTypeName: group.educationTypeName,
      subjects: subjects,
    );
  }
  static List<SubjectModel> _filterSubjects(
      List<SubjectModel> subjects,
      LibraryFilterState filters,
      ) {
    var result = subjects;

    // Filter by term
    if (filters.termValue != null && filters.termValue!.isNotEmpty) {
      final selectedKey = int.tryParse(filters.termValue!);
      result = result.where((s) {
        final termKey = s.term?.key;
        if (termKey == null) return false;
        if (termKey == 3) return selectedKey == 1 || selectedKey == 2 || selectedKey == 3;
        return termKey == selectedKey;
      }).toList();
    }

    // Filter by education system
    if (filters.educationSystemValue != null &&
        filters.educationSystemValue!.isNotEmpty) {
      result = result
          .where((s) => s.track?.educationType?.id == filters.educationSystemValue)
          .toList();
    }

    // Filter by division
    if (filters.divisionValue != null && filters.divisionValue!.isNotEmpty) {
      result = result
          .where((s) => s.track?.divisionId == filters.divisionValue)
          .toList();
    }

    return result;
  }
}
