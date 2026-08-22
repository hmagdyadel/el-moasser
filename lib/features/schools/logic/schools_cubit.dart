import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/name_model.dart';
import '../../profile/data/models/user_location_models.dart';
import '../data/model/schools_response.dart';
import '../data/repo/schools_repo.dart';
import 'schools_states.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
class SchoolsCubit extends Cubit<SchoolsStates> {
  final SchoolsRepo _repo;

  SchoolsCubit(this._repo) : super(const SchoolsStates.initialSchools());

  SchoolsModel? selectedSchool;
  List<SchoolsModel> schoolsList = [];
  List<SchoolsModel> filteredSchools = [];

  TextEditingController customSchoolName=TextEditingController();
  bool showCustomSchoolInput = false;

  // Create "Other" school model
  SchoolsModel get otherSchool => SchoolsModel(
        id: "-1",
        descriptions: Name(ar: "أخرى", en: "Other"),
      );

  // Check if a school is the "Other" option
  bool isOtherSchool(SchoolsModel? school) => school?.id == "-1";

  Future<void> getSchools(String dirID) async {
    schoolsList = [];
    if (selectedSchool == null) {
      showCustomSchoolInput = false;
    }
    emit(const SchoolsStates.loadingSchools());

    try {
      final response = await _repo.getSchools(dirID);
      response.when(
        success: (response) {
          schoolsList = response!;
          schoolsList.add(otherSchool);

          emit(SchoolsStates.successSchools(response));
        },
        failure: (error) {
          emit(SchoolsStates.errorSchools(
            message: error.errorMessage??'',
          ));
        },
      );
    } catch (e) {
      emit(SchoolsStates.errorSchools(
        message: e.toString(),
      ));
    }
  }

  void selectSchools(dynamic value) async {
    selectedSchool = value;

    if (isOtherSchool(value)) {
      showCustomSchoolInput = true;
    } else {
      showCustomSchoolInput = false;
      customSchoolName.clear();
    }

    emit(SchoolsStates.successSchools(value));
  }

  void resetSelection() {
    selectedSchool = null;
    customSchoolName.clear();
    emit(const SchoolsStates.loadedSchools());
  }

  void preSelect(UserSchoolModel school) {
    selectedSchool = SchoolsModel(
      id: school.id,
      code: school.code,
      descriptions: school.descriptions,
    );

    if (isOtherSchool(selectedSchool)) {
      showCustomSchoolInput = true;
    } else {
      showCustomSchoolInput = false;
    }

    emit(const SchoolsStates.loadedSchools());
  }

  void filterSchools(String query) {
    if (query.isEmpty) {
      filteredSchools = [];
      selectedSchool = otherSchool;
      emit(SchoolsStates.successSchools(otherSchool));
    } else {
      filteredSchools = schoolsList
          .where((s) =>
      s.id != "-1" &&
          (s.descriptions?.ar?.toLowerCase().contains(query.toLowerCase()) == true ||
              s.descriptions?.en?.toLowerCase().contains(query.toLowerCase()) == true))
          .toList();

      emit(SchoolsStates.successSchools(filteredSchools));
    }
  }
  void selectFromAutocomplete(SchoolsModel school) {
    selectedSchool = school;
    showCustomSchoolInput = false;
    customSchoolName.clear();
    filteredSchools = [];
    emit(SchoolsStates.successSchools(school));
  }
  void preSelectOther(String name) {
    selectedSchool = otherSchool;
    showCustomSchoolInput = true;
    customSchoolName.text = name;
    emit(const SchoolsStates.loadedSchools());
  }

  void setCustomSchoolName(String value){
    customSchoolName.text=value;
  }
/*
  bool hasValidSchoolSelection() {
    if (selectedSchool == null) return false;
    if (isOtherSchool(selectedSchool)) {
      return customSchoolName.text.isNotEmpty == true;
    }
    return true;
  }

  */

}
