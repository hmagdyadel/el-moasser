import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/models/rate_item_request.dart';
import '../data/repo/share_rate_item_repo.dart';
import 'share_rate_item_states.dart';

class ShareRateItemCubit extends Cubit<ShareRateItemStates> {
  final ShareRateItemRepo _shareRateItemRepo;

  ShareRateItemCubit(this._shareRateItemRepo)
    : super(const ShareRateItemStates.initial());

  Future<void> getNotificationsCount(
    String itemId,
    RateItemRequest rateItemRequest,
  ) async {
    emit(ShareRateItemStates.loading());
    try {
      final response = await _shareRateItemRepo.rateItem(
        itemId,
        rateItemRequest,
      );

      if (isClosed) return;

      response.when(
        success: (data) {
          emit(ShareRateItemStates.success());
        },
        failure: (error) {
          emit(
            ShareRateItemStates.error(
              message: error.errorMessage ?? 'Unknown error occurred',
            ),
          );
        },
      );
    } catch (e) {
      if (isClosed) return;
      emit(ShareRateItemStates.error(message: e.toString()));
    }
  }
}
