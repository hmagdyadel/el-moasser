import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/models/library_response.dart';
import '../data/repos/library_repo.dart';
import 'library_filter_helper.dart';
import 'library_filter_state.dart';
import 'library_states.dart';

class LibraryCubit extends Cubit<LibraryStates> {
  final LibraryRepo _libraryRepo;

  LibraryCubit(this._libraryRepo) : super(LibraryStates.initial());

  LibraryResponse? libraryResponse;
  final filterState = LibraryFilterState();

  // Expose filter selections for UI
  String? get selectedGradeValue => filterState.gradeValue;
  String? get selectedTermValue => filterState.termValue;
  String? get selectedYearValue => filterState.yearValue;
  String? get selectedEducationSystemValue => filterState.educationSystemValue;
  String? get selectedDivisionValue => filterState.divisionValue;
  bool get showDivisionRow => filterState.showDivisionRow;
  int get appliedFiltersCount => filterState.appliedFiltersCount;
  String? get selectedEducationTypeValue => filterState.educationTypeValue;


  Future<void> getLibraryContent() async {
    libraryResponse = null;
    emit(const LibraryStates.loading());

    try {
      final response = await _libraryRepo.getLibraryContent();
      response.when(
        success: (response) {
          libraryResponse = response;
          emit(LibraryStates.success(response));
        },
        failure: (error) {
          emit(LibraryStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(LibraryStates.error(message: e.toString()));
    }
  }

  void applyFilters({
    String? gradeValue,
    String? termValue,
    String? yearValue,
    String? educationSystemValue,
    String? divisionValue,
    String? educationTypeValue,
  }) {
    if (libraryResponse == null) return;

    filterState
      ..gradeValue = gradeValue
      ..termValue = termValue
      ..yearValue = yearValue
      ..educationSystemValue = educationSystemValue
      ..divisionValue = divisionValue
      ..educationTypeValue = educationTypeValue;

    final filteredResponse = LibraryResponse(
      allCourses: LibraryFilterHelper.filterGroups(
        libraryResponse!.allCourses ?? [],
        filterState,
      ),
      gradeCourses: libraryResponse!.gradeCourses,
      myCourses: libraryResponse!.myCourses,
      filters: libraryResponse!.filters,
    );

    emit(LibraryStates.filtered(filteredResponse));
  }

  void resetFilters() {
    filterState.reset();
    if (libraryResponse != null) {
      emit(LibraryStates.success(libraryResponse!));
    }
  }
}