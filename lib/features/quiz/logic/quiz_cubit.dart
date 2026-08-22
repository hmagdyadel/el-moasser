import 'package:easy_localization/easy_localization.dart';
import '../../../core/helpers/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/user_utilities.dart';
import '../../../core/networking/api_result.dart';
import '../data/models/course_exam_response.dart';
import '../data/models/question_model.dart';
import '../data/models/quiz_response.dart';
import '../data/models/quiz_submit_response_model.dart';
import '../data/models/user_question_answer_model.dart';
import '../data/models/video_data_response.dart';
import '../data/repo/repo/quiz_repo.dart';
import 'quiz_states.dart';

class QuizCubit extends Cubit<QuizStates> {
  final QuizRepo _repo;
  QuizCubit(this._repo) : super(const QuizStates.initialQuiz());

  QuizResponse? quizResponse;
  int hintRemainingViewCount = 0;
  int currentQuestionIndex = 0;
  Map<String, UserQuestionAnswer> answersMap = {};
  bool showAnswer = false;
  int quizDuration = 0;
  int reminingDurationForCurrentQuiz = 0;

  int totalQuestionsCount = 0;
  bool shouldSubmitQuiz=true;
  bool isTimeOut = false;

  /// True while the user is re-solving the questions they got wrong.
  /// The exam timer only runs on the first attempt.
  bool isCorrectionMode = false;

  void resetAll() {
    quizResponse = null;
    totalQuestionsCount = 0;
    quizResult = null;
    hintRemainingViewCount = 0;
    currentQuestionIndex = 0;
    quizDuration=0;
    answersMap = {};
    showAnswer = false;
    reminingDurationForCurrentQuiz = 0;
    shouldSubmitQuiz=true;
    isTimeOut = false;
    isCorrectionMode = false;
  }

  void setShowAnswer() {
    showAnswer = true; // showAnswer دائمًا true

    // إعادة isCorrect للسؤال الحالي فقط
    if (quizResponse != null) {
      final currentQuestionId =
          quizResponse!.questions?[currentQuestionIndex].id;
      if (currentQuestionId != null &&
          answersMap.containsKey(currentQuestionId)) {
        final currentAnswer = answersMap[currentQuestionId]!;
        answersMap[currentQuestionId] = currentAnswer.copyWith(
          isCorrect: false,
        );
      }
    }

    emit(QuizStates.successQuiz(showAnswer));
  }

  Future<void> getQuiz(String loId) async {
    resetAll();
    emit(const QuizStates.loadingQuiz());

    final appInfo = await _repo.getQuiz(loId, useMock: false);

    appInfo.when(
      success: (response) {
        quizResponse = response!;
        totalQuestionsCount = quizResponse?.questions?.length ?? 0;
        hintRemainingViewCount = quizResponse?.metadata?.freeAttempts ?? 0;
        quizDuration = quizResponse?.metadata?.duration ?? 0;
        reminingDurationForCurrentQuiz = quizDuration;
        initAnswersMap();
        emit(QuizStates.successQuiz(quizResponse));
      },
      failure: (error) {
        emit(QuizStates.errorQuiz(message: error.errorMessage ?? ""));
      },
    );
  }

  Map<String, UserQuestionAnswer> emptyMap(){
    Map<String, UserQuestionAnswer> emptyAnswers={};
    return emptyAnswers;
  }
  bool isQuestionCorrect({int? index}) {
    final currentQuestion =(quizResponse?.questions?.isNotEmpty??false)? quizResponse!.questions![index ?? currentQuestionIndex]:null;
    if (currentQuestion == null) return false;

    final currentQuestionId = currentQuestion.id;
    final userAnswer = answersMap[currentQuestionId];

    if (userAnswer == null) return false; // المستخدم لم يختار شيء بعد
    return userAnswer.isCorrect; // true إذا الإجابة صحيحة
  }

  bool isLastQuestion() {
    return currentQuestionIndex == (quizResponse?.questions?.length??1) - 1;
  }

  /// Toggle selected answer(s) and compute if question is correct
  void toggleAnswer(String questionID, AnswerModel answer) {
    if (showAnswer) return; // no changes allowed if showing answers

    // Get current question
    final currentQuestion = quizResponse?.questions?.firstWhere(
      (q) => q.id == questionID,
    );
    if (currentQuestion == null) return;

    // Get previous selection or initialize
    final selectedAnswers =
        answersMap[questionID]?.selectedAnswers ?? <AnswerModel>[];

    final existingIndex = selectedAnswers.indexWhere((a) => a.id == answer.id);

    List<AnswerModel> updatedAnswers = List.from(selectedAnswers);

    if (existingIndex != -1) {
      // Already selected, remove it
      updatedAnswers.removeAt(existingIndex);
    } else {
      if (currentQuestion.multiSelection) {
        // Multi-selection allowed, just add
        updatedAnswers.add(answer);
      } else {
        // Single selection: replace with new answer
        updatedAnswers = [answer];
      }
    }

    // Compute if question is fully correct
    final correctAnswers =
        currentQuestion.answers
            ?.where((ans) => ans.isCorrect ?? false)
            .toList() ??
        [];
    final isQuestionCorrect = _checkQuestionCorrect(
      updatedAnswers,
      correctAnswers,
    );

    // Update map
    answersMap[questionID] = UserQuestionAnswer(
      selectedAnswers: updatedAnswers,
      isCorrect: isQuestionCorrect,
    );

    emit(QuizStates.successQuiz(quizResponse!.copyWith()));
  }

  bool _checkQuestionCorrect(
    List<AnswerModel> selected,
    List<AnswerModel> correct,
  ) {
    if (selected.length != correct.length) return false;

    final selectedIds = selected.map((e) => e.id).toSet();
    final correctIds = correct.map((e) => e.id).toSet();
    return selectedIds.containsAll(correctIds);
  }

  void saveCurrentAnswer(BuildContext context) {
    final currentQuestion = quizResponse?.questions?[currentQuestionIndex];
    if (currentQuestion == null) return;

    final currentQuestionId = currentQuestion.id;
    final selectedAnswers =
        answersMap[currentQuestionId]?.selectedAnswers ?? [];

    if (selectedAnswers.isNotEmpty) {
      final correctAnswers =
          currentQuestion.answers
              ?.where((ans) => ans.isCorrect ?? false)
              .toList() ??
          [];

      final isCorrect = _checkQuestionCorrect(selectedAnswers, correctAnswers);

      answersMap[currentQuestionId!] = UserQuestionAnswer(
        selectedAnswers: selectedAnswers,
        isCorrect: isCorrect,
      );
      showAnswer = true;
      emit(QuizStates.successQuiz(!showAnswer));
    } else {
      context.showErrorToast("select_answers_prompt".tr());
    }
  }

  bool isAnswerSelected(String questionID, AnswerModel answer) {
    final selectedAnswers = answersMap[questionID]?.selectedAnswers ?? [];
    return selectedAnswers.any((a) => a.id == answer.id);
  }

  void nextQuestion() {
    if (currentQuestionIndex < quizResponse!.questions!.length - 1) {
      currentQuestionIndex++;
      showAnswer = false;
      emit(QuizStates.successQuiz(currentQuestionIndex));
    }
  }

  void previousQuestion() {
    if (currentQuestionIndex > 0) {
      currentQuestionIndex--;
      emit(QuizStates.successQuiz(currentQuestionIndex));
    }
  }
  void setCurrentIndex(int value) {
    currentQuestionIndex=value;
    emit(QuizStates.successQuiz(currentQuestionIndex));
  }

  void printSelectedAnswers() {
    if (answersMap.isEmpty) {
      debugPrint("No answers selected yet.");
      return;
    }

    answersMap.forEach((questionID, userAnswer) {
      debugPrint("Question ID: $questionID");

      if (userAnswer.selectedAnswers.isEmpty) {
        debugPrint("  No answers selected.");
      } else {
        for (var answer in userAnswer.selectedAnswers) {
          debugPrint(
            "  - ${answer.answer ?? "Empty answer"} (id: ${answer.id})",
          );
        }
      }
      debugPrint("  Is question correct: ${userAnswer.isCorrect}");
      debugPrint(""); // blank line
    });
  }

  void hintFreeTryDeduct() {
    hintRemainingViewCount = hintRemainingViewCount - 1;
    emit(QuizStates.successQuiz(hintRemainingViewCount));
  }

  Future<void> deductFromPoint(String loId) async {
    final appInfo = await _repo.deductPoints(loId);

    appInfo.when(
      success: (response) {
        UserUtilities().removePoints(
          quizResponse?.metadata?.deductionPoints ?? 0,
        );
      },
      failure: (error) {},
    );
  }

  List<AnswerModel> getCorrectAnswers() {
    final currentQuestion = quizResponse?.questions![currentQuestionIndex];
    return currentQuestion?.answers
            ?.where((ans) => ans.isCorrect ?? false)
            .toList() ??
        [];
  }


  QuizSubmitResponseModel? quizResult;
  Future<void> submitGPSQuiz(String loId) async {
    if(shouldSubmitQuiz)
    {
      emit(const QuizStates.loadingQuiz());

      final appInfo = await _repo.submitGPSQuiz(loId,bodyFactoryGpsExam());

      appInfo.when(
        success: (response) {
          quizResult=response;
          emit(QuizStates.successSubmitted(response));
        },
        failure: (error) {
          emit(QuizStates.errorQuiz(message: error.errorMessage ?? ""));
        },
      );
    }
    else{
      emit(const QuizStates.loadingQuiz());
      final appInfo = getLocalQuizResult();
      quizResult=appInfo;
      emit(QuizStates.successSubmitted(appInfo));
    }
  }
  Future<void> submitTeacherQuiz(String fallbackId) async {
    if(shouldSubmitQuiz)
    {
      emit(const QuizStates.loadingQuiz());

      String idToSubmit = quizResponse?.submissionId ?? fallbackId;
      final appInfo = await _repo.submitTeacherQuiz(idToSubmit,bodyFactoryTeacherExam());

      appInfo.when(
        success: (response) {
          quizResult=response;
          emit(QuizStates.successSubmitted(response));
        },
        failure: (error) {
          emit(QuizStates.errorQuiz(message: error.errorMessage ?? ""));
        },
      );
    }
    else{
      emit(const QuizStates.loadingQuiz());
      final appInfo = getLocalQuizResult();
      quizResult=appInfo;
      emit(QuizStates.successSubmitted(appInfo));
    }
  }
  Future<void> getQuizLastAttempts(String loId) async {
    emit(const QuizStates.loadingQuiz());
    final response = await _repo.getQuizLastAttempts(loId);
    response.when(
      success: (data) {
        emit(QuizStates.successQuiz(data));
      },
      failure: (error) {
        emit(QuizStates.errorQuiz(message: error.errorMessage ?? ""));
      },
    );
  }
  QuizSubmitResponseModel getLocalQuizResult() {
    final newlyCorrectIds = answersMap.entries
        .where((entry) => entry.value.isCorrect)
        .map((entry) => entry.key)
        .toSet();

    final remainingIncorrectIds = answersMap.entries
        .where((entry) => !entry.value.isCorrect)
        .map((entry) => entry.key)
        .toList();

    // Union previously correct question IDs with newly corrected ones
    final allCorrectIds = {
      ...?quizResult?.correctQuestionIds,
      ...newlyCorrectIds,
    }.toList();

    int totalTotal = totalQuestionsCount;
    if (totalTotal == 0) {
      totalTotal = (quizResult?.correctCount ?? 0) + (quizResult?.incorrectCount ?? 0);
      if (totalTotal == 0) {
        totalTotal = allCorrectIds.length + remainingIncorrectIds.length;
      }
    }

    final incorrectCount = remainingIncorrectIds.length;
    final correctCount = totalTotal > 0 ? (totalTotal - incorrectCount) : allCorrectIds.length;

    // The degree stays exactly as the exam was graded. A correction round is
    // solved locally and never submitted, so re-answering a question the
    // student got wrong does not earn its mark back — recomputing it from the
    // corrected counts handed a full mark to anyone who fixed everything, and
    // the end screen then celebrated the attempt as though it had been perfect
    // from the start. The counts above still track what is left to correct.
    final int updatedUserDegree = quizResult?.userDegree ?? correctCount;

    QuizSubmitResponseModel localQuizResult = QuizSubmitResponseModel(
      correctCount: correctCount,
      incorrectCount: incorrectCount,
      correctQuestionIds: allCorrectIds,
      incorrectQuestionIds: remainingIncorrectIds,
      userDegree: updatedUserDegree,
      maxDegree: quizResult?.maxDegree,
      previousSolveAttempts: quizResult?.previousSolveAttempts,
    );

    return localQuizResult;
  }
  Map<String,dynamic> bodyFactoryGpsExam(){
    Map<String,dynamic> body={
      "answers":answersMap.entries.map((entry){
        return {
          "questionId":entry.key,
          "selectedAnswerIds":entry.value.selectedAnswers
          .map((answer)=>answer.id).where((id) => id != null)
          .toList()
        };
      }).toList(),
      "duration":quizDuration-reminingDurationForCurrentQuiz
    };
    return body;
  }
  List<Map<String,dynamic>> bodyFactoryTeacherExam(){
    List<Map<String,dynamic>> body = answersMap.entries.map((entry){
      return {
        "questionId":entry.key,
        "selectedAnswerIds":entry.value.selectedAnswers
            .map((answer)=>answer.id).where((id) => id != null)
            .toList()
      };
    }).toList();
    return body;
  }



  void setNewQuiz(List<String> incorrectQuestionIds){
    if (totalQuestionsCount == 0) {
      totalQuestionsCount = (quizResult?.correctCount ?? 0) + (quizResult?.incorrectCount ?? 0);
      if (totalQuestionsCount == 0) {
        totalQuestionsCount = quizResponse?.questions?.length ?? 0;
      }
    }
    quizResponse!.questions=
        quizResponse!.questions
        ?.where((q) => incorrectQuestionIds.contains(q.id))
        .toList();
    currentQuestionIndex=0;
    answersMap={};
    isCorrectionMode = true;
    reminingDurationForCurrentQuiz = quizDuration;
    showAnswer=false;
    shouldSubmitQuiz=false;
    initAnswersMap();
    emit(QuizStates.successQuiz(currentQuestionIndex));
  }
  void initAnswersMap() {

    final questions = quizResponse?.questions ?? [];

    for (var q in questions) {
      if (q.id != null) {
        answersMap[q.id!] = UserQuestionAnswer(
          selectedAnswers: [],
          isCorrect: false,
        );
      }
    }
  }


  bool hasAnswer(String questionId) {
    final userAnswer = answersMap[questionId];
    return userAnswer != null && userAnswer.selectedAnswers.isNotEmpty;
  }



  Future<VideoDataResponse?> getVideoData(String loId) async {
    //emit(const QuizStates.loadingQuiz());

    final appInfo = await _repo.getVideoData(loId,useMock: false );
    return appInfo.when(
      success: (response) {
      // debugPrint("will response with data ${response?.toJson().toString()}");
        return response;
      },
      failure: (error) {
        debugPrint('❌ error if fetching video questions: ${error.errorMessage}');
        return null;
      },
    );
  }



  CourseExamResponse? courseExamResponse;
  Future<void> getStudentQuizzesForCourse(String courseId) async {
    //resetAll();
    courseExamResponse=null;
    emit(const QuizStates.loadingQuiz());

    final appInfo = await _repo.getStudentQuizzesForCourse(courseId);

    appInfo.when(
      success: (response) {
        courseExamResponse=response;
        if((response?.totalCount??0)<1){
          emit(QuizStates.emptyQuizzes());
          return;
        }
        emit(QuizStates.successQuiz(courseExamResponse));
        return;
      },
      failure: (error) {
        emit(QuizStates.errorQuiz(message: error.errorMessage ?? ""));
      },
    );
  }




  Future<void> startQuizForCourse({required String courseQuizId,required int reminingTime}) async {
    resetAll();
    emit(const QuizStates.loadingQuiz());

    final appInfo = await _repo.startQuizForCourse(courseQuizId);

    appInfo.when(
      success: (response) {
        quizResponse=response!;
        totalQuestionsCount = quizResponse?.questions?.length ?? 0;
        reminingDurationForCurrentQuiz = reminingTime;
        quizDuration = reminingTime;
        emit(QuizStates.successQuiz(quizResponse));
      },
      failure: (error) {
        emit(QuizStates.errorQuiz(message: error.errorMessage ?? ""));
      },
    );
  }
}
