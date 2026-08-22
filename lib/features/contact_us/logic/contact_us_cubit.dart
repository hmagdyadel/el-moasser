import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/repos/contact_us_repo.dart';
import 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsRepo contactUsRepo;

  ContactUsCubit(this.contactUsRepo) : super(ContactUsState.initial());

  Future<void> getContactUs() async {
    try {
      emit(const ContactUsState.loading());
      final response = await contactUsRepo.getContactUs();
      response.when(
        success: (contactUs) {
          if (contactUs == null) {
            emit(const ContactUsState.emptyInput());
            return;
          }
          emit(ContactUsState.success(contactUs));
        },
        failure: (error) =>
            emit(ContactUsState.error(message: error.errorMessage ?? '')),
      );
    } catch (e) {
      emit(ContactUsState.error(message: e.toString()));
    }
  }
}
