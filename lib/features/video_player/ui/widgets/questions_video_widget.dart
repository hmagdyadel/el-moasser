import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/html_latex_view.dart';
import 'package:el_moasser_app/features/quiz/data/models/question_group_model.dart';
import 'package:el_moasser_app/features/quiz/data/models/question_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../logic/video_player_cubit.dart';
import '../../logic/video_player_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class QuestionsVideoWidget extends StatefulWidget {
  const QuestionsVideoWidget({super.key});

  @override
  State<QuestionsVideoWidget> createState() => _QuestionsVideoWidgetState();
}

class _QuestionsVideoWidgetState extends State<QuestionsVideoWidget> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  int _currentIndexInGroup = 0;
  bool _isDismissing = false;
  bool _isReversing = false;

  Set<String> questionsShowingAnswer = {};
  Map<String, AnswerModel> userAnswers = {};

  /// Tracks the last displayed group so we can reset answers when
  /// a different question group appears (e.g. after seeking).
  QuestionGroupModel? _lastGroup;

  late final VideoPlayerCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<VideoPlayerCubit>();

    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  /// Resets all local answer state so the question appears fresh.
  void _resetQuestionState() {
    questionsShowingAnswer.clear();
    userAnswers = {};
    _currentIndexInGroup = 0;
    _isDismissing = false;
    _isReversing = false;
    _animController.forward(from: 0);
  }

  void saveUserAnswer({required String questionID, required AnswerModel answer}) {
    // Don't allow changing answer after checking
    if (questionsShowingAnswer.contains(questionID)) return;
    setState(() {
      userAnswers[questionID] = answer;
    });
  }

  void checkAnswer(String questionID) {
    setState(() {
      questionsShowingAnswer.add(questionID);
    });
  }

  /// Moves to the next question in the group, or ends the group.
  void _nextQuestion(QuestionGroupModel group) async {
    if (_isDismissing || _isReversing) return;

    if (_currentIndexInGroup < group.questions!.length - 1) {
      setState(() {
        _isDismissing = true;
      });
      await Future.delayed(const Duration(milliseconds: 300));
      if (!mounted) return;
      setState(() {
        _currentIndexInGroup++;
        _isDismissing = false;
      });
    } else {
      // All questions done — continue video
      setState(() {
        _isReversing = true;
      });
      await _animController.reverse();
      if (!mounted) return;
      _isReversing = false;
      _cubit.continueAfterQuestion();
    }
  }

  /// Seeks back to the review time and dismisses the question overlay.
  /// The question will re-appear naturally when the video reaches stopAt again.
  void _reviewWithTime(int backToSeconds) async {
    if (_isDismissing || _isReversing) return;
    setState(() {
      _isReversing = true;
    });
    await _animController.reverse();
    if (!mounted) return;
    _cubit.goToSecond(backToSeconds);
    // Reset local state so it's fresh when question appears again
    setState(() {
      _resetQuestionState();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
      builder: (context, state) {
        if (state is! VideoPlayerReady || state.changes.questionGroupModel == null || state.changes.questionGroupModel!.questions!.isEmpty) {
          // When the question overlay is dismissed, clear _lastGroup
          // so the same question gets a fresh state if it appears again.
          _lastGroup = null;
          return const SizedBox();
        }

        final group = state.changes.questionGroupModel!;

        // If a different question group has appeared, reset all answer state.
        if (_lastGroup != group) {
          _lastGroup = group;
          // Use addPostFrameCallback to avoid calling setState during build.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {
                _resetQuestionState();
              });
            }
          });
        }

        return AnimatedBuilder(
          animation: _animController,
          builder: (context, child) => FadeTransition(opacity: _fadeAnim, child: child),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: blackColor,
            child: SafeArea(
           //   padding: .all(edge),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isRtl = Directionality.of(context) == TextDirection.rtl;
                  final double dirMultiplier = isRtl ? -1.0 : 1.0;
                  final int remaining = group.questions!.length - _currentIndexInGroup;
                  final int stackCount = remaining > 3 ? 3 : remaining;

                  return Stack(
                    alignment: Alignment.center,
                    children: List.generate(stackCount, (stackIndex) {
                      final reversedIndex = stackCount - 1 - stackIndex;
                      final actualIndex = _currentIndexInGroup + reversedIndex;
                      final qId = group.questions![actualIndex].id;

                      final isDismissingThis = (reversedIndex == 0 && _isDismissing);
                      final visualIndex = _isDismissing ? (reversedIndex - 1).clamp(0, 2) : reversedIndex;

                      final scale = 1.0 - (visualIndex * 0.05);

                      return AnimatedSlide(
                        key: ValueKey(qId),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        offset: isDismissingThis ? Offset(1.5 * dirMultiplier, 0) : Offset(0.04 * visualIndex * dirMultiplier, 0),
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          scale: scale.toDouble(),
                          child: SizedBox(
                            width: constraints.maxWidth * 0.95,
                            height: constraints.maxHeight * 0.93,
                            child: Container(
                              decoration: BoxDecoration(
                                color: whiteColor,
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)],
                              ),
                              child: _buildQuestionPage(actualIndex, group),
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuestionPage(int index, QuestionGroupModel group) {
    final QuestionModel question = group.questions![index];
    final bool isRequired =group.required == true;
    final bool showAnswer = questionsShowingAnswer.contains(question.id);
    //question.body='''<p style="color:#000000;">يعتبر التوزيع الإلكتروني (2,7,8) لذرة ما توزيعًا صحيحًا علميًّا.</p>''';
    return SlideTransition(
      position: _slideAnim,
      child: Padding(
        padding: EdgeInsets.symmetric( horizontal: edge*0.8,vertical: edge /2),
        child:Column(
          children: [
            Row(
              children: [
                // ── Progress dots ──────────────────────────────────────────
                if (group.questions!.length > 1)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: List.generate(group.questions!.length, (i) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: i == index ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(color: i == index ? mainBlueColor : blue400.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(4)),
                      );
                    }),
                  ),
                Spacer(),
                // ── Bottom action row ──────────────────────────────────────
                if (isRequired)
                  _buildRequiredRow(question, group, showAnswer, index)
                else
                  _buildNonRequiredRow(question, group, showAnswer, index),
              ],
            ),
            SizedBox(height: 8,),
            Expanded(
                child: Row(
                  crossAxisAlignment: .start,
              children: [
                Expanded(
                  flex: 3,
                  child: SingleChildScrollView(
                    child: HtmlLatexView(htmlText: question.body??''),
                  ),
                ),
                Container(width: 2,color: blue100,margin: .symmetric(horizontal: 10),),
                Expanded(
                    flex: 2,
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: question.answers?.length ?? 0,
                      // gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 6),
                      itemBuilder: (context, i) {
                        final answer = question.answers![i];
                        final isSelected = _isAnswerSelected(question.id!, answer);
                        final isCorrect = answer.isCorrect == true;

                        ///     answer.answer=''' <p style="color:#000000;">✘</p>''';
                        return PressScale(
                          onTap: () {
                            saveUserAnswer(questionID: question.id!, answer: answer);
                            if (userAnswers.containsKey(question.id)) {
                              if (_isBranchingGroup(group)) {
                                final answer = userAnswers[question.id];
                                if (answer?.startAt != null) {
                                  _reviewWithTime(answer!.startAt!);
                                } else {
                                  _nextQuestion(group);
                                }
                              } else {
                                checkAnswer(question.id!);
                              }
                            }
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: EdgeInsets.all( edge * 0.8),
                            decoration: BoxDecoration(
                              color: blue50,
                              borderRadius: BorderRadius.circular(radiusInput),
                              border: Border.all(
                                color: _answerBorderColor(showAnswer: showAnswer, isSelected: isSelected, isCorrect: isCorrect, group: group),
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 22,
                                  height: 22,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(shape: BoxShape.circle, color: _answerCircleColor(showAnswer: showAnswer, isSelected: isSelected, isCorrect: isCorrect, group: group),),
                                  child: TitleText(fontSize: 6, text: (answer.letter ?? "").replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '').replaceAll(RegExp(r'[\.\,\)\(\-\s]'), '').trim().toUpperCase(), color: isSelected ? whiteColor : blackColor,),
                                ),
                                const SizedBox(width: 8),
                                Expanded(child: HtmlLatexView(htmlText: answer.answer ?? "")),
                                if(showAnswer&&!isCorrect&&isSelected)
                                  SvgPicture.asset(Assets.svgsCircleRedCheck),
                                if(showAnswer&&isCorrect)
                                  SvgPicture.asset(Assets.svgsCircleGreenCheck),
                              ],
                            ),
                          ),
                        );
                      },
                        separatorBuilder: (context, i){
                        return SizedBox(height: 8,);
                        }
                    )
                  ,),
              ],
            )
            )

          ],
        ) ,
      ),
    );
  }

  // ── REQUIRED questions: must answer correctly to continue ──────────
  Widget _buildRequiredRow(QuestionModel question, QuestionGroupModel group, bool showAnswer, int index) {
    final answeredCorrectly = _questionAnsweredCorrectly(question.id!);
    final isLast = _isLastQuestion(group, index);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // // Feedback badge
        // if (showAnswer && !_isBranchingGroup(group))
        //   if (answeredCorrectly) _feedbackBadge(correct: true) else _feedbackBadge(correct: false)
        // else
        //   const SizedBox.shrink(),


        // Action button
        if(showAnswer)
        GoButton(
          fun: () {
            if (!showAnswer) {
              // Only check if an answer is selected
              if (userAnswers.containsKey(question.id)) {
                if (_isBranchingGroup(group)) {
                  final answer = userAnswers[question.id];
                  if (answer?.startAt != null) {
                    _reviewWithTime(answer!.startAt!);
                  } else {
                    _nextQuestion(group);
                  }
                } else {
                  checkAnswer(question.id!);
                }
              }
            } else {
              if (_isBranchingGroup(group)) {
                final answer = userAnswers[question.id];
                if (answer?.startAt != null) {
                  _reviewWithTime(answer!.startAt!);
                } else {
                  _nextQuestion(group);
                }
              } else if (answeredCorrectly) {
                // Correct → next question or continue video
                _nextQuestion(group);
              } else {
                // Incorrect → seek back to backTo second
                _reviewWithTime(group.backTo ?? 1);
              }
            }
          },
          titleKey: _buttonLabel(showAnswer: showAnswer, answeredCorrectly: answeredCorrectly, isLast: isLast, group: group),
          w: 140,
          fontSize: 7,
          hi: 40,
          icon: Icon(Icons.arrow_forward_ios,color: whiteColor,size: 16,),
        )
        else
          SizedBox(height: 40,)
      ],
    );
  }

  // ── NON-REQUIRED questions: just skip past them ────────────────────
  Widget _buildNonRequiredRow(QuestionModel question, QuestionGroupModel group, bool showAnswer, int index) {
    final answeredCorrectly = _questionAnsweredCorrectly(question.id!);
    final isLast = _isLastQuestion(group, index);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // // Feedback badge
        // if (showAnswer && !_isBranchingGroup(group))
        //   if (answeredCorrectly)
        //     _feedbackBadge(correct: true)
        //   else
        //     _feedbackBadge(correct: false)
        // else
        //   const SizedBox.shrink(),


        // Skip button (only shown if we aren't displaying a purely Correct state)
        if (!(showAnswer && (_isBranchingGroup(group) || answeredCorrectly)))
          PressScale(
            onTap: () => _nextQuestion(group),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SubTitleText(
                  text: (!showAnswer) ? "skip".tr() : "skip_and_continue".tr(),
                  color: blue400, fontSize: 8, decoration: TextDecoration.underline,),
            ),
          ),

        const SizedBox(width: 8),

        // Action button
        if(showAnswer)
        GoButton(
          fun: () {
            if (!showAnswer) {
              // Only check if an answer is selected
              if (userAnswers.containsKey(question.id)) {
                if (_isBranchingGroup(group)) {
                  final answer = userAnswers[question.id];
                  if (answer?.startAt != null) {
                    _reviewWithTime(answer!.startAt!);
                  } else {
                    _nextQuestion(group);
                  }
                } else {
                  checkAnswer(question.id!);
                }
              }
            } else {
              if (_isBranchingGroup(group))
              {
                final answer = userAnswers[question.id];
                if (answer?.startAt != null) {
                  _reviewWithTime(answer!.startAt!);
                } else {
                  _nextQuestion(group);
                }
              }
              else if (answeredCorrectly) {
                // Correct → next question or continue video
                _nextQuestion(group);
              } else {
                // Incorrect → seek back to backTo second
                _reviewWithTime(group.backTo!);
              }
            }
          },
          titleKey: _buttonLabel(
              showAnswer: showAnswer,
              answeredCorrectly: answeredCorrectly, isLast: isLast, group: group),
          w: 110,
          fontSize: 7,
          hi: 35 ,
          icon: Icon(Icons.arrow_forward_ios,color: whiteColor,size: 14,),
        )
        else
          SizedBox(height: 35,)
      ],
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────

  String _buttonLabel({required bool showAnswer, required bool answeredCorrectly, required bool isLast, required QuestionGroupModel group}) {
    if (!showAnswer) {
      return _isBranchingGroup(group) ? "send".tr() : "check_the_answer".tr();
    }
    if (_isBranchingGroup(group) || answeredCorrectly) {
      return isLast ? "continue".tr() : "next".tr();
    }
    return "review_with_time".tr(args: [(group.backTo ?? 1).toHMS().toString()]);
  }

  // Widget _feedbackBadge({required bool correct}) {
  //   return Container(
  //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  //     alignment: Alignment.center,
  //     decoration: BoxDecoration(color: whiteColor, borderRadius: BorderRadius.circular(radiusInput)),
  //     child: Row(
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         Container(
  //           width: 22,
  //           height: 22,
  //           padding: const EdgeInsets.all(5),
  //           decoration: BoxDecoration(color: correct ? mainGreenColor : mainRedColor, borderRadius: BorderRadius.circular(keyboardRadius)),
  //           child: SvgPicture.asset(correct ? Assets.svgsCheck : Assets.svgsCloseIcon, colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn)),
  //         ),
  //         const SizedBox(width: 4),
  //         TitleText(text: correct ? "right_answer2".tr() : "wrong_answer2".tr(), fontSize: 10, color: correct ? mainGreenColor : mainRedColor),
  //       ],
  //     ),
  //   );
  // }

  Color _answerCircleColor({required bool showAnswer, required bool isSelected, required bool isCorrect, required QuestionGroupModel group}) {
    if (showAnswer) {
      if (_isBranchingGroup(group)) {
        return isSelected ? mainGreenColor : answersColor;
      }
      if (isCorrect) return mainGreenColor;
      if (isSelected && !isCorrect) return mainRedColor;
      return blue100;
    }
    if (isSelected) {
      return mainBlueColor;
    }
    return blue200;
  }
  Color _answerBorderColor({required bool showAnswer, required bool isSelected, required bool isCorrect, required QuestionGroupModel group}) {
    if (showAnswer) {
      if (_isBranchingGroup(group)) {
        return isSelected ? mainGreenColor : answersColor;
      }
      if (isCorrect) return mainGreenColor;
      if (isSelected && !isCorrect) return mainRedColor;
      return blue50;
    }
    if (isSelected) return mainBlueColor;
    return blue50;
  }

  bool _isBranchingGroup(QuestionGroupModel group) => group.branchingQuestion == true;

  bool _isLastQuestion(QuestionGroupModel group, int index) => index == group.questions!.length - 1;

  bool _isAnswerSelected(String questionID, AnswerModel answer) => userAnswers[questionID] == answer;

  bool _questionAnsweredCorrectly(String questionID) => userAnswers[questionID]?.isCorrect == true;
}
