import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/features/subject_tree/data/repos/subject_repo.dart';
import 'package:el_moasser_app/features/subject_tree/logic/subject_tree_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/subject_tree_response.dart';

class SubjectTreeCubit extends Cubit<SubjectTreeStates> {
  final SubjectTreeRepo _repo;

  SubjectTreeCubit(this._repo) : super(const SubjectTreeStates.initial());

  List<SubjectsTreeData> subjectTreeResponse = [];


  void getSubjectTree(String subjectId) async {
    subjectTreeResponse.clear();
    emit(const SubjectTreeStates.loading());

    try {
      final response = await _repo.getSubjectTree(subjectId);
      response.when(
        success: (response) {
          subjectTreeResponse = response!;

          emit(SubjectTreeStates.success(response));
        },
        failure: (error) {
          emit(SubjectTreeStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(SubjectTreeStates.error(message: e.toString()));
    }
  }

  List<SubjectsTreeData> selectedTree = [];

  void onTreeRemoved(dynamic tree) {
    final removedId = (tree as SubjectsTreeData).id;
    selectedTree.removeWhere((c) => c.id == removedId);
    emit(SubjectTreeStates.success(selectedTree.length));
  }
  void onTreeConfirmed(List<dynamic> trees) {

    selectedTree = trees.cast<SubjectsTreeData>();
    emit(SubjectTreeStates.success(selectedTree.length));

  }

}
