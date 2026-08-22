import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../data/models/library_response.dart';
import '../../logic/library_cubit.dart';
import 'choose_division_bottom_sheet.dart';
import 'choose_education_system_bottom_sheet.dart';
import 'choose_grade_bottom_sheet.dart';
import 'choose_term_bottom_sheet.dart';
import 'choose_year_bottom_sheet.dart';

class FilterBottomSheetController {
  final LibraryFilters filters;
  final LibraryCubit cubit;

  String? selectedTermValue;
  String? selectedGradeValue;
  String? selectedYearValue;
  String? selectedEducationSystemValue;
  String? selectedDivisionValue;
  String? selectedEducationTypeValue;

  static const gradesRequiringDivision = {
    'dda39394-f313-4360-ae1d-6a566db0f837',
    '3f5a273d-cea3-4e3d-91fd-9299d233ab01',
  };

  FilterBottomSheetController({
    required this.filters,
    required this.cubit,
  }) {
    // Initialize from cubit's current selections
    selectedTermValue = cubit.selectedTermValue;
    selectedGradeValue = cubit.selectedGradeValue;
    selectedYearValue = cubit.selectedYearValue;
    selectedEducationSystemValue = cubit.selectedEducationSystemValue;
    selectedDivisionValue = cubit.selectedDivisionValue;
    selectedEducationTypeValue = cubit.selectedEducationTypeValue;

  }

  bool get _gradeRequiresDivision =>
      selectedGradeValue != null &&
          gradesRequiringDivision.contains(selectedGradeValue);

  bool get showDivisionRow =>
      _gradeRequiresDivision &&
          selectedEducationSystemValue != null &&
          availableDivisions.isNotEmpty;

  int get appliedFiltersCount {
    int count = 0;
    if (selectedGradeValue?.isNotEmpty ?? false) count++;
    if (selectedTermValue?.isNotEmpty ?? false) count++;
    if (selectedYearValue?.isNotEmpty ?? false) count++;
    if (selectedEducationSystemValue?.isNotEmpty ?? false) count++;
    if (selectedDivisionValue?.isNotEmpty ?? false) count++;
    if (selectedEducationTypeValue?.isNotEmpty ?? false) count++;
    return count;
  }

  // ── Label getters ──────────────────────────────────────────────────────────

  String get termLabel {
    if (selectedTermValue == null) return "first_term".tr();
    final match = filters.terms?.firstWhere(
          (t) => t.value == selectedTermValue,
      orElse: () => FilterOption(id: ''),
    );
    return match?.name ?? '';
  }

  String get gradeLabel {
    if (selectedGradeValue == null) return "all".tr();
    final match = filters.grades?.firstWhere(
          (g) => g.value == selectedGradeValue,
      orElse: () => FilterOption(id: ''),
    );
    return match?.name ?? "all".tr();
  }

  String get yearLabel {
    if (selectedYearValue == null) {
      return filters.years?.first.name ?? '2026';
    }
    final match = filters.years?.firstWhere(
          (y) => y.value == selectedYearValue,
      orElse: () => FilterOption(id: ''),
    );
    return match?.name ?? '2026';
  }

  String get educationSystemLabel {
    if (filters.educationSystems?.isEmpty ?? true) return '';
    if (selectedEducationSystemValue == null) {
      return filters.educationSystems!.first.name ?? '';
    }
    final match = filters.educationSystems?.firstWhere(
          (e) => e.value == selectedEducationSystemValue,
      orElse: () => DivisionOption(),
    );
    return match?.name ?? '';
  }

  String get divisionLabel {
    if (availableDivisions.isEmpty) return '';
    if (selectedDivisionValue == null) return availableDivisions.first.name ?? '';
    final match = availableDivisions.firstWhere(
          (e) => e.value == selectedDivisionValue,
      orElse: () => DivisionOption(),
    );
    return match.name ?? '';
  }
  String get educationTypeLabel {
    if (filters.educationTypes?.isEmpty ?? true) return '';
    if (selectedEducationTypeValue == null) {
      return filters.educationTypes!.first.name ?? '';
    }
    final match = filters.educationTypes?.firstWhere(
          (e) => e.value == selectedEducationTypeValue,
      orElse: () => DivisionOption(),
    );
    return match?.name ?? '';
  }

  // ── Open sheet methods ─────────────────────────────────────────────────────

  Future<String?> openTermSheet(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChooseTermBottomSheet(
        selectedValue: selectedTermValue,
        options: filters.terms ?? [],
      ),
    );
  }

  Future<String?> openGradeSheet(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChooseGradeBottomSheet(
        selectedValue: selectedGradeValue,
        options: filters.grades ?? [],
      ),
    );
  }

  Future<String?> openYearSheet(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChooseYearBottomSheet(
        selectedValue: selectedYearValue,
        options: filters.years ?? [],
      ),
    );
  }

  Future<String?> openEducationSystemSheet(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChooseEducationSystemBottomSheet(
        selectedValue: selectedEducationSystemValue,
        options: filters.educationSystems ?? [], // ← educationSystems not educationTypes
      ),
    );
  }

  List<DivisionOption> get availableDivisions {
    if (selectedEducationSystemValue == null) return [];
    final match = filters.educationSystems?.firstWhere(
          (e) => e.value == selectedEducationSystemValue,
      orElse: () => DivisionOption(),
    );
    return match?.divisions ?? [];
  }

  Future<String?> openDivisionSheet(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChooseDivisionBottomSheet(
        selectedValue: selectedDivisionValue,
        options: availableDivisions, // ← from selected educationSystem's divisions
      ),
    );
  }

  Future<String?> openEducationTypeSheet(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChooseEducationSystemBottomSheet(
        selectedValue: selectedEducationTypeValue,
        options: filters.educationTypes ?? [],
      ),
    );
  }


  void reset() {
    selectedGradeValue = null;
    selectedTermValue = null;
    selectedYearValue = null;
    selectedEducationSystemValue = null;
    selectedDivisionValue = null;
    selectedEducationTypeValue = null;
  }
}