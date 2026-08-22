class LibraryFilterState {
  String? gradeValue;
  String? termValue;
  String? yearValue;
  String? educationSystemValue;
  String? divisionValue;
  String? educationTypeValue;
  static const gradesRequiringDivision = {
    'dda39394-f313-4360-ae1d-6a566db0f837', // Second Secondary
    '3f5a273d-cea3-4e3d-91fd-9299d233ab01', // Third Secondary
  };

  bool get showDivisionRow =>
      gradeValue != null && gradesRequiringDivision.contains(gradeValue);

  bool get hasAnyFilter =>
      (gradeValue?.isNotEmpty ?? false) ||
          (termValue?.isNotEmpty ?? false) ||
          (yearValue?.isNotEmpty ?? false) ||
          (educationSystemValue?.isNotEmpty ?? false) ||
          (divisionValue?.isNotEmpty ?? false);

  int get appliedFiltersCount {
    int count = 0;
    if (gradeValue?.isNotEmpty ?? false) count++;
    if (termValue?.isNotEmpty ?? false) count++;
    if (yearValue?.isNotEmpty ?? false) count++;
    if (educationSystemValue?.isNotEmpty ?? false) count++;
    if (divisionValue?.isNotEmpty ?? false) count++;
    if (educationTypeValue?.isNotEmpty ?? false) count++;
    return count;
  }

  void reset() {
    gradeValue = null;
    termValue = null;
    yearValue = null;
    educationSystemValue = null;
    divisionValue = null;
    educationTypeValue = null;
  }

  LibraryFilterState copyWith({
    String? gradeValue,
    String? termValue,
    String? yearValue,
    String? educationSystemValue,
    String? divisionValue,
  }) {
    return LibraryFilterState()
      ..gradeValue = gradeValue ?? this.gradeValue
      ..termValue = termValue ?? this.termValue
      ..yearValue = yearValue ?? this.yearValue
      ..educationSystemValue = educationSystemValue ?? this.educationSystemValue
      ..divisionValue = divisionValue ?? this.divisionValue;
  }
}