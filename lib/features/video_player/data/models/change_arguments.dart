import 'dart:ui';

import 'package:el_moasser_app/features/quiz/data/models/question_group_model.dart';

class ChangeArguments {
  final bool isPlaying;
  bool showControls;
  bool showLogo;
  bool showChapters;
  bool showIntro;
  bool voiceOnly;
  Offset userCodePosition;
  final Duration position;
  final Duration duration;
  final int? selectedTrackIndex;
  //List<QuestionModel>?questions;
  final QuestionGroupModel? questionGroupModel;
  final bool isBookmarked;

  ChangeArguments({
    required this.isPlaying,
    required this.showControls,
    required this.showLogo,
    required this.showChapters,
    this.showIntro = true,
    this.voiceOnly = false,
    this.selectedTrackIndex,
    this.position = Duration.zero,
    this.userCodePosition = Offset.zero,
    this.duration = Duration.zero,
    //  this.questions,
    this.questionGroupModel,
    this.isBookmarked = false,
  });

  ChangeArguments copyWith({
    bool? isPlaying,
    bool? showControls,
    bool? voiceOnly,
    bool? showChapters,
    bool? showIntro,
    bool? showLogo,
    Duration? position,
    Offset? userCodePosition,
    Duration? duration,
    int? selectedTrackIndex,
    bool? isBookmarked,

    bool clearQuestions = false,
    QuestionGroupModel? questionGroupModel,
  }) {
    return ChangeArguments(
      isPlaying: isPlaying ?? this.isPlaying,
      showLogo: showLogo ?? this.showLogo,
      showControls: showControls ?? this.showControls,
      voiceOnly: voiceOnly ?? this.voiceOnly,
      showChapters: showChapters ?? this.showChapters,
      showIntro: showIntro ?? this.showIntro,
      userCodePosition: userCodePosition ?? this.userCodePosition,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      selectedTrackIndex: selectedTrackIndex ?? this.selectedTrackIndex,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      //questions: clearQuestions ? null : (questions ?? this.questions),
      questionGroupModel: clearQuestions
          ? null
          : (questionGroupModel ?? this.questionGroupModel),
    );
  }
}
