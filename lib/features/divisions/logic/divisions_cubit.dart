import 'package:collection/collection.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/divisions_response.dart';
import '../data/repo/divisions_repo.dart';
import 'divisions_states.dart';
class DivisionsCubit extends Cubit<DivisionsStates> {
  final DivisionsRepo _repo;

  DivisionsCubit(this._repo) : super(const DivisionsStates.initialDivisions());

  DivisionsModel? selectedDivision;

  List<DivisionsModel> divisionList = [];

  Future<void> getDivisions({bool setOld =false}) async {
    divisionList = [];
    selectedDivision = null;
    emit(const DivisionsStates.loadingDivisions());
    try {
      final response = await _repo.getDivisions();
      response.when(
        success: (response) {
          divisionList=response!;
          if(setOld){
            final targetData = (UserUtilities().loginData?.userData.userType == 'parent')
                ? UserUtilities().activeChildForParent
                : UserUtilities().userDataForActiveAccount;
            selectedDivision = divisionList.firstWhereOrNull((item)=>item.id==targetData?.divisionId);
          }
          emit(DivisionsStates.successDivisions(response));
        },
        failure: (error) {
          emit(DivisionsStates.errorDivisions(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(DivisionsStates.errorDivisions(message: e.toString()));
    }
  }

  void selectDivision(DivisionsModel value) async {
    emit(const DivisionsStates.loadingDivisions());

    selectedDivision = value;

    emit(const DivisionsStates.loadedDivisions());
  }


  void resetSelection() {
    selectedDivision = null;
    divisionList=[];
    emit(const DivisionsStates.loadedDivisions());
  }

}
