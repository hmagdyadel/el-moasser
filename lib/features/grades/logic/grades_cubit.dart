import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/grades_response.dart';
import '../data/repo/grades_repo.dart';
import 'grades_states.dart';
import '../../../../features/subjects/data/model/subject_list_response.dart';

class GradesCubit extends Cubit<GradesStates> {
  final EducationGradesRepo _repo;

  GradesCubit(this._repo) : super(const GradesStates.initialGrades());

  GradesModel? selectedGrade;
  TermModel? selectedTerm;

  List<GradesModel> gradesList = [];
  List<TermModel> termsList = [];

  Future<void> getGrades({bool setOld =false}) async {
    gradesList = [];
    selectedGrade = null;
    emit(const GradesStates.loadingGrades());
    try {
      final response = await _repo.getGrades();
      response.when(
        success: (response) {
          gradesList = response!;
          if(setOld)
            {
              selectedGrade = (UserUtilities().loginData?.userData.userType == 'parent')
                  ? UserUtilities().activeChildForParent?.grade
                  : UserUtilities().userDataForActiveAccount?.grade;
            }
          emit(GradesStates.successGrades(response));
        },
        failure: (error) {
          emit(GradesStates.errorGrades(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(GradesStates.errorGrades(message: e.toString()));
    }
  }
  Future<void> getTeacherGrades() async {
    gradesList = [];
    selectedGrade = null;
    emit(const GradesStates.loadingGrades());
    try {
      final response = await _repo.getTeacherGrades();
      response.when(
        success: (response) {
          gradesList = response!;

          emit(GradesStates.successGrades(response));
        },
        failure: (error) {
          emit(GradesStates.errorGrades(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(GradesStates.errorGrades(message: e.toString()));
    }
  }

  Future<void> getTermsForGrade(String gradeId) async {
    termsList = [];
    selectedTerm = null;
    emit(const GradesStates.loadingGrades());
    try {
      final response = await _repo.getTermsForGrade(gradeId);
      response.when(
        success: (response) {
          termsList = response!;
          emit(GradesStates.successGrades(response));
        },
        failure: (error) {
          emit(GradesStates.errorGrades(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(GradesStates.errorGrades(message: e.toString()));
    }
  }

  void selectGrade(GradesModel value) async {
    emit(const GradesStates.loadingGrades());

    selectedGrade = value;
    termsList = [];
    selectedTerm = null;

    emit(const GradesStates.loadedGrades());
  }

  void selectTerm(TermModel value) async {
    emit(const GradesStates.loadingGrades());

    selectedTerm = value;

    emit(const GradesStates.loadedGrades());
  }

  void resetSelection() {
    selectedGrade = null;
    selectedTerm = null;
    termsList = [];
    emit(const GradesStates.loadedGrades());
  }
}
