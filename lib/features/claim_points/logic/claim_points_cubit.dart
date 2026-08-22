import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/models/claim_points_model.dart';
import '../data/repo/claim_points_repo.dart';
import 'claim_points_states.dart';

class ClaimPointsCubit extends Cubit<ClaimPointsStates> {
  final ClaimPointsRepo _claimPointsRepo;

  ClaimPointsCubit(this._claimPointsRepo)
    : super(const ClaimPointsStates.initial());

  /// Marks notification as viewed with optimistic UI update
  Future<void> claimPoints(ClaimPointsModel claimPointsModel) async {

    try {
      emit(ClaimPointsStates.loading());

      _claimPointsRepo.claimPoints(claimPointsModel).then((response) {
        response.when(
          success: (response) {
            // Hold the new total back from the UI: the claim dialog + coin
            // animation reveal it. `ClaimPointListener` flushes it in every
            // path, so the points still land if no animation runs.
            UserUtilities().updatePoints(
              totalPoint: response?.totalPoints ?? 0,
              deferNotify: true,
            );
            emit(ClaimPointsStates.success(response));
          },
          failure: (error) {
            UserUtilities().flushPendingPoints();
            emit(ClaimPointsStates.error(message: error.errorMessage ?? ""));
          },
        );
      });
    } catch (e) {
      UserUtilities().flushPendingPoints();
      debugPrint('Error in claim Points $e');
    }
  }

  /// Registers that the student opened the object. Awaited by the caller —
  /// this is what marks it visited, so anything that refetches the score
  /// afterwards has to wait for it.
  Future<void> accessLo(String loId) async {

    try {
      await _claimPointsRepo.accessLearningObject(loId);
    } catch (e) {
      debugPrint('Error in claim Points $e');
    }
  }
  Future<void> setTime(String loId,watchingTime) async {

    try {
      _claimPointsRepo.setTime(loId,{
        "lastPositionSeconds":watchingTime
      });
    } catch (e) {
      debugPrint('Error in claim Points $e');
    }
  }
}
