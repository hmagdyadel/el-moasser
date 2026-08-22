

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:el_moasser_app/features/login/data/models/login_response.dart';
import 'package:el_moasser_app/features/persons/logic/persons_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/user_utilities.dart';
import '../../../core/models/verify_password_request.dart';
import '../../../core/networking/api_result.dart';
import '../data/repo/persons_repo.dart';

class PersonsCubit extends Cubit<PersonsState> {
  final PersonsRepo _personsRepo;

  PersonsCubit(this._personsRepo)
    : super(const PersonsState.initial());


  UserDataModel? selectedChild;
  String? errorMessage;

  void refreshChildData(UserDataModel child) {
    if (linkedUserList != null) {
      final index = linkedUserList!.indexWhere((e) => e.id == child.id);
      if (index != -1) {
        linkedUserList![index] = child;
        emit(PersonsState.success(linkedUserList));
      }
    } else {
      // If the list is null for some reason, at least emit success with a new list
      linkedUserList = [child];
      emit(PersonsState.success(linkedUserList));
    }
  }
  void searchForPerson({required String searchKey}) async {
    try {
      emit(const PersonsState.loading());
      if(searchKey.isEmpty){
        errorMessage="phone_hint_error".tr();
        emit(PersonsState.error(error: ApiErrorModel(errorMessage: errorMessage!)));
        return;
      }


      final response = await _personsRepo.searchForPersons(searchKey);


      response.when(
        success: (apiResponse) {
          errorMessage=null;
          selectedChild=apiResponse?.firstOrNull;
          if(selectedChild!=null) {
            emit(PersonsState.successSearch(selectedChild));
          }
          else{
            emit(PersonsState.error(error: ApiErrorModel(errorMessage:'no_person_found_with_entered_data'.tr())));


          }
        },
        failure: (error) {
          errorMessage=error.errorMessage;
          emit(PersonsState.error(error: ApiErrorModel(errorMessage: error.toString())));

        },
      );
    } catch (e) {
      emit(PersonsState.error(error: ApiErrorModel(errorMessage: e.toString())));

    }
  }

  List<UserDataModel>?linkedUserList;
  Future<void> getLinkedUsers() async {
    try {
      linkedUserList=null;
      if (UserUtilities().loginData?.actAsChild != true) {
        UserUtilities().activeChildForParent = null;
      }
      emit(const PersonsState.loading());
      final response = await _personsRepo.getLinkedUsers();
      response.when(
        success: (apiResponse) {
          linkedUserList=apiResponse!;
          linkedUserList?.sort(
                (a, b) => (a.fullName ?? '')
                .toLowerCase()
                .compareTo(
              (b.fullName ?? '').toLowerCase(),
            ),
          );
          if(linkedUserList?.isEmpty??true){
            emit(PersonsState.empty());
          }
         else{
           emit(PersonsState.success(linkedUserList));
         }
        },
        failure: (error) {
          emit(PersonsState.error(error: error));
        },
      );
    } catch (e) {
      emit(PersonsState.error(error: ApiErrorModel(errorMessage: e.toString())));

    }
  }
  Future<void> sendAddRequest(String id ) async {
    try {
      emit(const PersonsState.loading());
      var data={
        'targetUserId':id
      };
      final response = await _personsRepo.sendAddRequest(data);


      response.when(
        success: (apiResponse) {

          emit(PersonsState.successAddRequest("link_request_sent_successfully".tr()));
        },
        failure: (error) {
          emit(PersonsState.error(error: error));
        },
      );
    } catch (e) {
      emit(PersonsState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  Future<void> verifyPassword(String password) async {
    try {
      emit(const PersonsState.loadingVerifyPassword());
      final response = await _personsRepo.verifyPassword(
        VerifyPasswordRequest(password: password),
      );
      response.when(
        success: (isValid) {

          if (isValid == true) {
            emit(PersonsState.successVerifyPassword(isValid));
          } else {
            emit(PersonsState.error(
              error: ApiErrorModel(
                errorMessage: "incorrect_password".tr(),
              ),
            ));
          }
        },
        failure: (error) {
          emit(PersonsState.error(error: error));
        },
      );
    } catch (e) {
      emit(PersonsState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  Future<void> unlinkDependents(String studentId) async {
    try {
      emit(const PersonsState.loadingSeparateAccount());
      final response = await _personsRepo.unlinkDependents(studentId);
      response.when(
        success: (_) {
          emit(PersonsState.successSeparateAccount("unlink_success".tr()));
          getLinkedUsers();
        },
        failure: (error) {
          emit(PersonsState.error(error: error));
        },
      );
    } catch (e) {
      emit(PersonsState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  Future<void> activateChild() async {
    try {
      emit(const PersonsState.loadingActivate());
      final response = await _personsRepo.activateChild();
      response.when(
        success: (_) {
          emit(PersonsState.successActivate("reactive_successfully".tr()));
          getLinkedUsers();
        },
        failure: (error) {
          emit(PersonsState.error(error: error));
        },
      );
    } catch (e) {
      emit(PersonsState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }
}
