import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import '../../profile/data/models/user_location_models.dart';
import '../data/model/governorates_response.dart';
import '../data/repo/governorates_repo.dart';
import 'governorates_status.dart';

class GovernoratesCubit extends Cubit<GovernoratesStates> {
  final GovernoratesRepo _repo;

  GovernoratesCubit(this._repo)
      : super(const GovernoratesStates.initialGovernorates()) ;

  GovernoratesModel? selectedGovernorate;
  List<GovernoratesModel> governoratesList = [];

  Future<void> getGovernorates() async {
    governoratesList = [];
    emit(const GovernoratesStates.loadingGovernorates());

    try {
      final response = await _repo.getGovernorates();
      response.when(
        success: (response) {
          governoratesList = response!;
          emit(GovernoratesStates.successGovernorates(response));
        },
        failure: (error) {
          emit(GovernoratesStates.errorGovernorates(
            message: error.errorMessage??'',
          ));
        },
      );
    } catch (e) {
      emit(GovernoratesStates.errorGovernorates(
        message: e.toString(),
      ));
    }
  }

  void selectGovernorate(dynamic value) async {
    emit(const GovernoratesStates.loadingGovernorates());
    selectedGovernorate = value;

    emit(const GovernoratesStates.loadedGovernorates());
  }

  void resetSelection() {
    selectedGovernorate = null;
    emit(const GovernoratesStates.loadedGovernorates());
  }

  void preSelect(UserGovernoateModel gov) {
    selectedGovernorate = GovernoratesModel(
      id: gov.id,
      code: gov.code,
      descriptions: gov.descriptions,
    );
    emit(const GovernoratesStates.loadedGovernorates());
  }
}
