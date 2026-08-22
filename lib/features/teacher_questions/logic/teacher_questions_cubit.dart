import 'package:el_moasser_app/features/teacher_questions/data/models/teacher_question_model.dart';
import 'package:el_moasser_app/features/teacher_questions/data/repos/teacher_questions_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/string_constants.dart';
import '../../../core/networking/api_result.dart';
import 'teacher_questions_state.dart';

class TeacherQuestionsCubit extends Cubit<TeacherQuestionsState> {
  final TeacherQuestionsRepo _repo;

  TeacherQuestionsCubit(this._repo) : super(TeacherQuestionsState.initial());



  List<TeacherQuestionModel> questionList = [];
  int totalCount = 0;
  int pageNumber = 1;
  int pageSize = 15;
  bool hasReachedMax = false;
  bool isLoadingMore = false;

  String searchQuery = "";

  /// Separate selection maps: one for GPS bank questions, one for teacher's own.
  /// Both are keyed by question id and survive tab switches / list reloads.
  final Map<String, TeacherQuestionModel> _selectedGpsQuestions = {};
  final Map<String, TeacherQuestionModel> _selectedTeacherQuestions = {};

  /// Bumped on every selection change so the emitted Freezed state is never
  /// equal to the previous one (otherwise BlocBuilder skips the rebuild).
  int _selectionVersion = 0;

  // ── Getters ────────────────────────────────────────────────────────────────

  List<TeacherQuestionModel> get selectedGpsQuestionsList =>
      _selectedGpsQuestions.values.toList();

  List<TeacherQuestionModel> get selectedTeacherQuestionsList =>
      _selectedTeacherQuestions.values.toList();

  /// Combined list (GPS first, then teacher questions).
  List<TeacherQuestionModel> get selectedQuestionsList =>
      [..._selectedGpsQuestions.values, ..._selectedTeacherQuestions.values];

  int get selectedCount =>
      _selectedGpsQuestions.length + _selectedTeacherQuestions.length;

  int get selectedDuration =>
      [..._selectedGpsQuestions.values, ..._selectedTeacherQuestions.values]
          .fold(0, (sum, q) => sum + (q.duration ?? 0));

  bool isSelected(String? id, {required bool isGps}) {
    if (id == null) return false;
    return isGps
        ? _selectedGpsQuestions.containsKey(id)
        : _selectedTeacherQuestions.containsKey(id);
  }

  // ── Seed (pre-fill from a previous visit) ──────────────────────────────────

  /// Pre-fill GPS-bank selections.
  void seedGpsSelection(List<TeacherQuestionModel> questions) {
    for (final q in questions) {
      if (q.id != null) {
        q.isSelected = true;
        _selectedGpsQuestions[q.id!] = q;
      }
    }
  }

  /// Pre-fill teacher-question selections.
  void seedTeacherSelection(List<TeacherQuestionModel> questions) {
    for (final q in questions) {
      if (q.id != null) {
        q.isSelected = true;
        _selectedTeacherQuestions[q.id!] = q;
      }
    }
  }

  /// Legacy helper: seeds into GPS map (kept for call-sites not yet updated).
  void seedSelection(List<TeacherQuestionModel> questions) =>
      seedGpsSelection(questions);

  // ── Toggle ─────────────────────────────────────────────────────────────────

  /// Toggle a question's selection.
  /// Pass [isGps]=true for GPS-bank questions, false for teacher questions.
  void toggleSelection(TeacherQuestionModel question, {required bool isGps}) {
    final id = question.id;
    if (id == null) return;
    final map = isGps ? _selectedGpsQuestions : _selectedTeacherQuestions;
    if (map.containsKey(id)) {
      map.remove(id);
      question.isSelected = false;
    } else {
      question.isSelected = true;
      map[id] = question;
    }
    _emitSelectionChanged();
  }

  // ── Deselect all ───────────────────────────────────────────────────────────

  void deselectAll() {
    for (final q in _selectedGpsQuestions.values) {
      q.isSelected = false;
    }
    for (final q in _selectedTeacherQuestions.values) {
      q.isSelected = false;
    }
    // Also clear flags on currently displayed list.
    for (final q in questionList) {
      q.isSelected = false;
    }
    _selectedGpsQuestions.clear();
    _selectedTeacherQuestions.clear();
    _emitSelectionChanged();
  }

  /// Emit an always-distinct state so BlocBuilder/BlocConsumer rebuild.
  void _emitSelectionChanged() {
    _selectionVersion++;
    emit(TeacherQuestionsState.success(_selectionVersion));
  }

  /// Re-apply persisted selection onto a freshly loaded list so previously
  /// selected questions show as checked when returning to a tab.
  void _applySelection(List<TeacherQuestionModel> list, {required bool isGps}) {
    final map = isGps ? _selectedGpsQuestions : _selectedTeacherQuestions;
    for (final q in list) {
      q.isSelected = q.id != null && map.containsKey(q.id);
    }
  }

  List<TeacherQuestionModel> get filteredQuestionList {
    if (searchQuery.isEmpty) return questionList;
    return questionList.where((q) {
      final query = searchQuery.toLowerCase();
      final inHead = (q.head ?? "").toLowerCase().contains(query);
      final inBody = (q.body ?? "").toLowerCase().contains(query);
      final inChoices = (q.choicesList ?? []).any((c) => (c.answer ?? "").toLowerCase().contains(query));
      return inHead || inBody || inChoices;
    }).toList();
  }

  void searchQuestions(String query) {
    searchQuery = query;
    emit(TeacherQuestionsState.success(filteredQuestionList)); // Trigger rebuild with filtered list
  }

  Future<void> getTeacherQuestions({bool loadMore = false}) async {
    if (loadMore) {
      if (hasReachedMax || isLoadingMore) return;
      isLoadingMore = true;
      pageNumber++;
      emit(TeacherQuestionsState.success(questionList)); // trigger rebuild for loader
    } else {
      questionList.clear();
      pageNumber = 1;
      hasReachedMax = false;
      isLoadingMore = false;
      emit(const TeacherQuestionsState.loading());
    }

    try {
      final response = await _repo.getTeacherQuestions(pageNumber, pageSize);
      response.when(
        success: (response) {
          if (loadMore) {
            questionList.addAll(response!.questionList ?? []);
            isLoadingMore = false;
          } else {
            questionList = response!.questionList ?? [];
          }

          _applySelection(response.questionList ?? [], isGps: false);

          totalCount = response.totalCount ?? 0;

          if ((response.questionList ?? []).isEmpty || questionList.length >= totalCount) {
            hasReachedMax = true;
          }

          emit(TeacherQuestionsState.success(response));
        },
        failure: (error) {
          if (loadMore) {
            pageNumber--;
            isLoadingMore = false;
            emit(TeacherQuestionsState.error(message: error.errorMessage ?? ''));
          } else {
            emit(TeacherQuestionsState.error(message: error.errorMessage ?? ''));
          }
        },
      );
    } catch (e) {
      if (loadMore) {
        pageNumber--;
        isLoadingMore = false;
      }
      emit(TeacherQuestionsState.error(message: e.toString()));
    }
  }
  Future<void> duplicateQuestion(TeacherQuestionModel question) async {
    emit(const TeacherQuestionsState.loading());
    try {
      final Map<String, dynamic> json = {
        "head": question.head ?? "",
        "body": question.body ?? "",
        "duration": question.duration ?? 0,
        "questionTypeId": multipleChoiceTypeId,
        "answerHint": 'answerHint',
        "keywords": 'keywords',
        "level": levelIOfDifficulty,
        "answers": (question.choicesList ?? []).asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return {
            "body": item.answer ?? "",
            "isCorrect": item.isCorrect,
            "sortOrder": index,
          };
        }).toList(),
      };
      final response = await _repo.createQuestion(json);
      response.when(
        success: (data) {
          getTeacherQuestions();
        },
        failure: (error) {
          emit(TeacherQuestionsState.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(TeacherQuestionsState.error(message: e.toString()));
    }
  }

  Future<void> getGpsQuestions({bool loadMore = false,required String subjectId,required List<String>treeIds}) async {
    if (loadMore) {
      if (hasReachedMax || isLoadingMore) return;
      isLoadingMore = true;
      pageNumber++;
      emit(TeacherQuestionsState.success(questionList)); // trigger rebuild for loader
    } else {
      questionList.clear();
      pageNumber = 1;
      hasReachedMax = false;
      isLoadingMore = false;
      emit(const TeacherQuestionsState.loading());
    }

    try {
      final response = await _repo.getGpsQuestions(subjectId:subjectId,pageNumber:pageNumber,pageSize: pageSize,treeIds:treeIds );
      response.when(
        success: (response) {
          if (loadMore) {
            questionList.addAll(response!.questionList ?? []);
            isLoadingMore = false;
          } else {
            questionList = response!.questionList ?? [];
          }

          _applySelection(response.questionList ?? [], isGps: true);

          totalCount = response.totalCount ?? 0;

          if ((response.questionList ?? []).isEmpty || questionList.length >= totalCount) {
            hasReachedMax = true;
          }

          emit(TeacherQuestionsState.success(response));
        },
        failure: (error) {
          if (loadMore) {
            pageNumber--;
            isLoadingMore = false;
            emit(TeacherQuestionsState.error(message: error.errorMessage ?? ''));
          } else {
            emit(TeacherQuestionsState.error(message: error.errorMessage ?? ''));
          }
        },
      );
    } catch (e) {
      if (loadMore) {
        pageNumber--;
        isLoadingMore = false;
      }
      emit(TeacherQuestionsState.error(message: e.toString()));
    }
  }





}
