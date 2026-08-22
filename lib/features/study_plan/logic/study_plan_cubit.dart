//import 'package:aio_scanner/aio_scanner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/study_plan_model.dart';
import '../data/study_plan_repo.dart';
import 'study_plan_states.dart';


class StudyPlanCubit extends Cubit<StudyPlanStates> {
  final StudyPlanRepo _repo;

  StudyPlanCubit(this._repo) : super(const StudyPlanStates.initial());

  List<MonthStudyModel> monthStudyPlanList=[];

  /// Set [preserveSelection] when reloading a plan the user is already looking
  /// at — claiming points on an LO refreshes the plan, and resetting to the
  /// first month/week there would throw the user out of the week they opened
  /// the LO from.
  Future<void> getStudyPlan({required String subjectID, bool preserveSelection = false}) async {
    final previousMonthCode = preserveSelection ? selectedMonth?.monthCode : null;
    final previousWeekId = preserveSelection ? selectedWeek?.id : null;
    final previousWeekIndex = preserveSelection && selectedWeek != null
        ? (selectedMonth?.weeksList?.indexOf(selectedWeek!) ?? -1)
        : -1;

    monthStudyPlanList.clear();
    emit(const StudyPlanStates.loading());

    try {
      final response = await _repo.getStudyPlan(subjectId: subjectID);
      response.when(
        success: (data) {
          monthStudyPlanList = data!.months!;
          _applySelection(monthCode: previousMonthCode, weekId: previousWeekId, weekIndex: previousWeekIndex);
          emit(StudyPlanStates.success(data));
        },
        failure: (error) {
          emit(StudyPlanStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(StudyPlanStates.error(message: e.toString()));
    }
  }

  /// Points the selection at the freshly fetched objects. Every fetch rebuilds
  /// the models, so the previously selected instances are gone — they are
  /// matched by code/id instead. Falls back to the first entry when the month
  /// or week no longer exists, and when nothing was selected to begin with.
  void _applySelection({String? monthCode, String? weekId, int weekIndex = -1}) {
    if (monthStudyPlanList.isEmpty) {
      selectedMonth = null;
      selectedWeek = null;
      return;
    }

    final matchedMonth = monthStudyPlanList.where((m) => m.monthCode != null && m.monthCode == monthCode).firstOrNull;
    selectedMonth = matchedMonth ?? monthStudyPlanList.first;

    final weeks = selectedMonth?.weeksList ?? const <WeekStudyModel>[];
    if (matchedMonth == null) {
      selectedWeek = weeks.firstOrNull;
      return;
    }

    // Position within the month is the fallback, since weeks may come back
    // without an id to match on.
    selectedWeek =
        weeks.where((w) => w.id != null && w.id == weekId).firstOrNull ??
        (weekIndex >= 0 && weekIndex < weeks.length ? weeks[weekIndex] : weeks.firstOrNull);
  }

  ///////////changing data ui

  MonthStudyModel? selectedMonth;
  void goNextMonth() {
    if (!isLastMonth()) {
      emit(StudyPlanStates.loading());
      selectedMonth = monthStudyPlanList[getIndexOfCurrentMonth() + 1];
      selectedWeek = selectedMonth?.weeksList?.firstOrNull;
      emit(StudyPlanStates.loaded());
    }

  }

  void goPreviousMonth() {
    if (!isFirstMonth()) {
      emit(StudyPlanStates.loading());
      selectedMonth = monthStudyPlanList[getIndexOfCurrentMonth() - 1];
      selectedWeek = selectedMonth?.weeksList?.firstOrNull;
      emit(StudyPlanStates.loaded());
    }
  }
  bool isFirstMonth(){
    return selectedMonth?.monthCode==monthStudyPlanList.firstOrNull?.monthCode;
  }
  bool isLastMonth(){
    return selectedMonth?.monthCode==monthStudyPlanList.lastOrNull?.monthCode;
  }
  int getIndexOfCurrentMonth(){
    return monthStudyPlanList.indexWhere((item)=>selectedMonth?.monthCode==item.monthCode);
  }

  WeekStudyModel? selectedWeek;
  void setSelectedWeek(int index){
    emit(StudyPlanStates.loading());
    selectedWeek = selectedMonth?.weeksList?[index];
    emit(StudyPlanStates.loaded());

  }
}

