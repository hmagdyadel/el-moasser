import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/networking/api_error_model.dart';
import 'scan_subject_states.dart';
import '../data/repos/subject_repo.dart';
import '../../../core/networking/api_result.dart';

class ScanSubjectCubit extends Cubit<ScanSubjectStates> {
  final SubjectRepo _repo;

  ScanSubjectCubit(this._repo) : super(const ScanSubjectStates.initial());

  Future<void> addScannedSubject(String barcode,int forceAdd) async {
    emit(const ScanSubjectStates.loading());

    try {
      // Teacher accounts carry no gradeId, so the bang operators here threw a
      // null-check error before the request was ever made. Pass it through as
      // nullable and let the repo omit it.
      final response = await _repo.addScannedSubject(barcode: barcode,forceAdd: forceAdd,gradeId: UserUtilities().userDataForActiveAccount?.gradeId);

      response.when(
        success: (data) {
          emit(ScanSubjectStates.success(data));
        },
        failure: (error) {
          final errorNew=error.status==409?ApiErrorModel(status: 409,errorMessage: barcode):error;
          emit(ScanSubjectStates.error(error: errorNew));
        },
      );
    } catch (e) {
      emit(ScanSubjectStates.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  /// Reset to initial state after handling the result
  void reset() {
    emit(const ScanSubjectStates.initial());
  }
}
