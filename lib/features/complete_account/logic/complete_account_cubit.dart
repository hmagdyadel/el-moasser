import 'dart:io';

import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../data/model/complete_account_model.dart';
import '../data/repos/complete_account_repo.dart';
import 'complete_account_states.dart';

class CompleteAccountCubit extends Cubit<CompleteAccountStates> {
  final CompleteAccountRepo _repo;

  CompleteAccountCubit(this._repo)
    : super(const CompleteAccountStates.initial());

  void completeAccount({
     String? govId,
     String? dirId,
     String? schoolId,
     String? newSchoolName,
    File? image,
  }) async {
    emit(const CompleteAccountStates.loading());

    final response = await _repo.completeAccount(
      CompleteAccountModel(
        govId: govId,
        dirId: dirId,
        newSchoolName: newSchoolName,
        schoolId: schoolId=="-1"?null:schoolId,
      ),
      image,
    );

    response.when(
      success: (response) {
        if (UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.student.name ||
            UserUtilities().activeChildForParent != null) {
          UserUtilities().userDataForActiveAccount = response!;
        }
        emit(CompleteAccountStates.success(response));
      },
      failure: (error) {
        emit(CompleteAccountStates.error(message: error));
      },
    );
  }
}
