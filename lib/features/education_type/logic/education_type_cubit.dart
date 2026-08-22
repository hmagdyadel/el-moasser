import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/model/education_type_response.dart';
import '../data/repo/education_type_repo.dart';
import 'education_type_states.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';

class EducationTypeCubit extends Cubit<EducationTypeStates> {
  final EducationTypeRepo _repo;

  EducationTypeCubit(this._repo) : super(const EducationTypeStates.initialEducationType()) ;

  EductionTypeModel? selectedType;
  List<EductionTypeModel> eductionTypesList = [];

  Future<void> getEducationType({bool setOld =false}) async {
    selectedType = null;
    eductionTypesList = [];
    emit(const EducationTypeStates.loadingEducationType());

    try {
      final response = await _repo.getEducationTypes();
      response.when(
        success: (response) {
          eductionTypesList = response!;
          if(setOld)
            {
              selectedType = (UserUtilities().loginData?.userData.userType == 'parent')
                  ? UserUtilities().activeChildForParent?.educationType
                  : UserUtilities().userDataForActiveAccount?.educationType;
            }
          emit(EducationTypeStates.successEducationType(response));
        },
        failure: (error) {
          emit(EducationTypeStates.errorEducationType(
            message: error.errorMessage??"",
          ));
        },
      );
    } catch (e) {
      emit(EducationTypeStates.errorEducationType(
        message: e.toString(),
      ));
    }
  }

  void selectType(dynamic value) async {
    emit(const EducationTypeStates.loadingEducationType());
    selectedType = value;

    emit(const EducationTypeStates.initialEducationType());
  }


  void resetSelection() {
    selectedType = null;
    emit(const EducationTypeStates.initialEducationType());
  }
}
