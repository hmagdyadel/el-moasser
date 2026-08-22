import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../login/data/models/login_response.dart';

import '../data/model/stage_model.dart';
import '../data/model/teacher_track_model.dart';
import '../data/model/teacher_subject_model.dart';
import '../data/repos/teacher_subjects_repo.dart';
import 'teacher_subjects_states.dart';

class TeacherSubjectsCubit extends Cubit<TeacherSubjectsStates> {
  final TeacherSubjectsRepo _repo;
  int _updateIndex = 0;

  // Data lists
  List<StageModel> stagesList = [];
  List<TeacherTrackModel> tracksList = [];

  // Selections in add-subject dialog
  StageModel? selectedStage;
  TeacherTrackModel? selectedTrack;

  // Added subjects list
  List<TeacherSubjectEntry> addedSubjects = [];

  TeacherSubjectsCubit(this._repo)
      : super(const TeacherSubjectsStates.initial()) {
    loadSavedSubjects();
  }

  void loadSavedSubjects() {
    final user = UserUtilities().userDataForActiveAccount;
    if (user?.teacherTrackStages != null) {
      addedSubjects = user!.teacherTrackStages!
          .map((e) {
            if (e.stage == null || e.track == null) return null;
            return TeacherSubjectEntry(
              stage: StageModel(
                id: e.stage!.id,
                code: e.stage!.code,
                descriptions: e.stage!.descriptions,
              ),
              track: TeacherTrackModel(
                id: e.track!.id,
                name: e.track!.name,
              ),
            );
          })
          .whereType<TeacherSubjectEntry>()
          .toList();
    } else {
      addedSubjects = [];
    }
    emit(TeacherSubjectsStates.loaded(updateIndex: ++_updateIndex));
  }

  Future<void> getStages() async {
    emit(const TeacherSubjectsStates.loadingStages());
    try {
      final response = await _repo.getStages();
      response.when(
        success: (data) {
          stagesList = data ?? [];
          emit(TeacherSubjectsStates.loaded(updateIndex: ++_updateIndex));
        },
        failure: (error) {
          emit(TeacherSubjectsStates.error(
            message: error.errorMessage ?? '',
          ));
        },
      );
    } catch (e) {
      emit(TeacherSubjectsStates.error(message: e.toString()));
    }
  }

  Future<void> getTracks(String stageId) async {
    emit(const TeacherSubjectsStates.loadingTracks());
    try {
      final response = await _repo.getTracks(stageId);
      response.when(
        success: (data) {
          tracksList = data ?? [];
          emit(TeacherSubjectsStates.loaded(updateIndex: ++_updateIndex));
        },
        failure: (error) {
          emit(TeacherSubjectsStates.error(
            message: error.errorMessage ?? '',
          ));
        },
      );
    } catch (e) {
      emit(TeacherSubjectsStates.error(message: e.toString()));
    }
  }

  void selectStage(StageModel stage) {
    selectedStage = stage;
    selectedTrack = null;
    tracksList = [];
    emit(TeacherSubjectsStates.loaded(updateIndex: ++_updateIndex));
    if (stage.id != null) {
      getTracks(stage.id!);
    }
  }

  void selectTrack(TeacherTrackModel track) {
    selectedTrack = track;
    emit(TeacherSubjectsStates.loaded(updateIndex: ++_updateIndex));
  }

  void addSubject() {
    if (selectedStage != null && selectedTrack != null) {
      // Avoid duplicates
      final alreadyExists = addedSubjects.any(
        (e) => e.track.id == selectedTrack!.id && e.stage.id == selectedStage!.id,
      );
      if (!alreadyExists) {
        final backup = List<TeacherSubjectEntry>.from(addedSubjects);
        addedSubjects.add(TeacherSubjectEntry(
          stage: selectedStage!,
          track: selectedTrack!,
        ));
        selectedStage = null;
        selectedTrack = null;
        saveSubjects(backup: backup);
      } else {
        selectedStage = null;
        selectedTrack = null;
        emit(TeacherSubjectsStates.loaded(updateIndex: ++_updateIndex));
      }
    }
  }

  void removeSubject(int index) {
    if (index >= 0 && index < addedSubjects.length) {
      final backup = List<TeacherSubjectEntry>.from(addedSubjects);
      addedSubjects.removeAt(index);
      saveSubjects(backup: backup);
    }
  }

  void resetSelections() {
    selectedStage = null;
    selectedTrack = null;
    emit(TeacherSubjectsStates.loaded(updateIndex: ++_updateIndex));
  }

  Future<void> saveSubjects({List<TeacherSubjectEntry>? backup}) async {
    emit(const TeacherSubjectsStates.saving());
    try {
      final subjects = addedSubjects
          .map((e) => TeacherSubjectModel(
                trackId: e.track.id!,
                stageId: e.stage.id!,
              ))
          .toList();

      final response = await _repo.saveTeacherSubjects(subjects);
      response.when(
        success: (_) {
          // Update local UserUtilities cache
          final currentUser = UserUtilities().userDataForActiveAccount;
          if (currentUser != null) {
            currentUser.teacherTrackStages = addedSubjects.map((e) {
              return TeacherTrackStageModel(
                stageId: e.stage.id,
                trackId: e.track.id,
                stage: TeacherTrackStageStageModel(
                  id: e.stage.id,
                  code: e.stage.code,
                  descriptions: e.stage.descriptions,
                ),
                track: TeacherTrackStageTrackModel(
                  id: e.track.id,
                  name: e.track.name,
                ),
              );
            }).toList();
            UserUtilities().userDataForActiveAccount = currentUser;
          }
          emit(TeacherSubjectsStates.saved(updateIndex: ++_updateIndex));
        },
        failure: (error) {
          if (backup != null) {
            addedSubjects = backup;
          }
          emit(TeacherSubjectsStates.error(
            message: error.errorMessage ?? '',
          ));
        },
      );
    } catch (e) {
      if (backup != null) {
        addedSubjects = backup;
      }
      emit(TeacherSubjectsStates.error(message: e.toString()));
    }
  }
}

/// Holds a paired stage + track entry that the teacher added.
class TeacherSubjectEntry {
  final StageModel stage;
  final TeacherTrackModel track;

  TeacherSubjectEntry({required this.stage, required this.track});
}
