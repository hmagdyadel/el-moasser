import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repos/deep_link_repo.dart';
import 'deep_link_state.dart';

class DeepLinkCubit extends Cubit<DeepLinkState> {
  final DeepLinkRepo _deepLinkRepo;

  DeepLinkCubit(this._deepLinkRepo) : super(const DeepLinkState.initial());

  Future<void> getLearningObjectByQrCode(String code) async {
    emit(const DeepLinkState.loading());
    final result = await _deepLinkRepo.getQrCodeObject(code);
    result.when(
      success: (learningObjects) {
        if (learningObjects != null && learningObjects.isNotEmpty) {
          emit(DeepLinkState.success(learningObjects.first));
        } else {
          emit(const DeepLinkState.empty('No learning object found for this QR code.'));
        }
      },
      failure: (error) {
        emit(DeepLinkState.error(error: error));
      },
    );
  }
}
