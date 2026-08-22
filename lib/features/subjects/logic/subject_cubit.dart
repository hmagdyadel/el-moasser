import 'package:el_moasser_app/features/subjects/logic/subject_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//import 'package:image/image.dart' as img;
import '../../../core/networking/api_result.dart';
import '../data/model/subject_list_response.dart';
import '../data/repos/subject_repo.dart';

class SubjectCubit extends Cubit<SubjectStates> {
  final SubjectRepo _repo;

  SubjectCubit(this._repo) : super(const SubjectStates.initial());

  List<SubjectModel>? subjectList;
  SubjectModel? selectedSubject;

  int selectedTerm = 1;

  void selectSubject(SubjectModel value) {
    selectedSubject = value;
    emit(const SubjectStates.loaded());
  }

  void resetSelection() {
    selectedSubject = null;
    subjectList = null;
    emit(const SubjectStates.initial());
  }

  Future<void> getHomeSubjectsList({int? termKey}) async {
    selectedTerm = termKey ?? selectedTerm;
    emit(const SubjectStates.loading());

    try {
      final response = await _repo.getSubjectList(termKey: selectedTerm);

      response.when(
        success: (data) {
          if (data == null || data.isEmpty) {
            emit(const SubjectStates.emptyInput());
          } else {
            subjectList = data;
            emit(SubjectStates.success(data));
          }
        },
        failure: (error) {
          emit(SubjectStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(SubjectStates.error(message: e.toString()));
    }
  }

  Future<void> filterSubjects({
    String? termId,
    String? trackId,
    String? gradeId,
    String? name,
  }) async {
    emit(const SubjectStates.loading());

    try {
      final response = await _repo.filterSubjects(
        termId: termId,
        trackId: trackId,
        gradeId: gradeId,
        name: name,
      );

      response.when(
        success: (data) {
          if (data == null || data.isEmpty) {
            subjectList = [];
            emit(const SubjectStates.emptyInput());
          } else {
            subjectList = data;
            emit(SubjectStates.success(data));
          }
        },
        failure: (error) {
          emit(SubjectStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(SubjectStates.error(message: e.toString()));
    }
  }
}
