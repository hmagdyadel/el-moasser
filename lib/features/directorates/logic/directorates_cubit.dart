import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../profile/data/models/user_location_models.dart';
import '../data/model/directorates_response.dart';
import '../data/repo/directorates_repo.dart';
import 'directorates_states.dart';

class DirectoratesCubit extends Cubit<DirectoratesStates> {
  final DirectoratesRepo _repo;

  DirectoratesCubit(this._repo)
    : super(const DirectoratesStates.initialDirectorates());

  DirectoratesModel? selectedDirectorate;
  List<DirectoratesModel> directoratesList = [];

  Future<void> getDirectorates(String govID) async {
    directoratesList = [];
    emit(const DirectoratesStates.loadingDirectorates());

    try {
      final response = await _repo.getGovernorates(govID);
      response.when(
        success: (response) {
          directoratesList = response!;
          emit(DirectoratesStates.successDirectorates(response));
        },
        failure: (error) {
          emit(
            DirectoratesStates.errorDirectorates(
              message: "error.getUserFriendlyMessage()",
            ),
          );
        },
      );
    } catch (e) {
      emit(DirectoratesStates.errorDirectorates(message: e.toString()));
    }
  }

  void selectDirectorate(dynamic value) async {
    emit(const DirectoratesStates.loadingDirectorates());
    selectedDirectorate = value;

    emit(const DirectoratesStates.loadedDirectorates());
  }

  void resetSelection() {
    selectedDirectorate = null;
    emit(const DirectoratesStates.loadedDirectorates());
  }

  void preSelect(UserDirectorateModel dir) {
    selectedDirectorate = DirectoratesModel(
      id: dir.id,
      code: dir.code,
      descriptions: dir.descriptions,
    );
    emit(const DirectoratesStates.loadedDirectorates());
  }
}
