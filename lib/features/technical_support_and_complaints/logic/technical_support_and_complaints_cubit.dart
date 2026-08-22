import 'package:el_moasser_app/features/technical_support_and_complaints/data/repos/technical_support_and_complaints_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import 'technical_support_and_complaints_state.dart';

class TechnicalSupportAndComplaintsCubit
    extends Cubit<TechnicalSupportAndComplaintsState> {
  TechnicalSupportAndComplaintsRepo technicalSupportAndComplaintsRepo;

  TechnicalSupportAndComplaintsCubit(this.technicalSupportAndComplaintsRepo)
    : super(TechnicalSupportAndComplaintsState.initial());

  Future<void> getFaqs() async {
    try {
      emit(const TechnicalSupportAndComplaintsState.loading());
      final response = await technicalSupportAndComplaintsRepo.getFaqs();
      response.when(
        success: (faqs) =>
            emit(TechnicalSupportAndComplaintsState.success(faqs ?? [])),
           // emit(TechnicalSupportAndComplaintsState.emptyInput()),
        failure: (error) => emit(
          TechnicalSupportAndComplaintsState.error(
            message: error.errorMessage ?? '',
          ),
        ),
      );
    } catch (e) {
      emit(TechnicalSupportAndComplaintsState.error(message: e.toString()));
    }
  }
}
