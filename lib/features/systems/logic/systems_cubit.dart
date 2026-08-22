import 'package:collection/collection.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/user_utilities.dart';
import '../../../core/validators/name_validator.dart';
import '../../../core/validators/phone_validator.dart';

import '../data/model/system_response.dart';
import '../data/repo/systems_repo.dart';
import 'systems_states.dart';

class SystemsCubit extends Cubit<SystemsStates> {
  final SystemsRepo _repo;

  SystemsCubit(this._repo) : super(const SystemsStates.initialSystems());

  SystemsModel? selectedSystem;

  static RegExp get nameInputRegex => NameValidator.nameInputRegex;

  static RegExp get phoneInputRegex => PhoneValidator.phoneInputRegex;

  List<SystemsModel> systemList = [];

  Future<void> getSystem({bool setOld = false}) async {
    systemList = [];
    selectedSystem = null;
    emit(const SystemsStates.loadingSystems());
    try {
      final response = await _repo.getSystems();
      response.when(
        success: (response) {
          systemList = response!;
          if (setOld) {
            final targetData = (UserUtilities().loginData?.userData.userType == 'parent')
                ? UserUtilities().activeChildForParent
                : UserUtilities().userDataForActiveAccount;
            selectedSystem = systemList.firstWhereOrNull(
              (item) =>
                  item.id ==
                  targetData?.secondarySystemId,
            );
          }
          emit(SystemsStates.successSystems(response));
        },
        failure: (error) {
          emit(SystemsStates.errorSystems(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(SystemsStates.errorSystems(message: e.toString()));
    }
  }

  void selectSystem(SystemsModel value) async {
    emit(const SystemsStates.loadingSystems());

    selectedSystem = value;

    emit(const SystemsStates.loadedSystems());
  }

  void resetSelection() {
    selectedSystem = null;
    systemList = [];
    emit(const SystemsStates.loadedSystems());
  }
}
