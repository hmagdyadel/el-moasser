import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../generated/assets.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../../data/models/question_model.dart';
import '../../logic/quiz_cubit.dart';
import '../../logic/quiz_states.dart';
import '../../../../core/theming/widgets/alert_model_widget.dart';
import 'solution_hint_widget.dart';
import 'solution_steps_widget.dart';
import 'subject_warning_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ControlButtons extends StatelessWidget {
  const ControlButtons({
    super.key,
    required this.learningObject,
    required this.isResultAfterAllQuiz,
    this.teacherQuiz,
  });
  final LearningObjectModel learningObject;
  final bool isResultAfterAllQuiz;
  final bool? teacherQuiz;

  @override
  Widget build(BuildContext context) {
    final quizCubit = context.read<QuizCubit>();
debugPrint(teacherQuiz.toString());
    return Padding(
      padding: EdgeInsets.all(edge),
      child: BlocBuilder<QuizCubit, QuizStates>(
        builder: (context, state) {
          return Column(
            mainAxisSize: .min,
            children: [
              Divider(color: blue100),
              if (!(teacherQuiz ?? true)) ...[
                if (quizCubit.showAnswer)
                  Row(
                    children: [
                      Expanded(
                        child: quizCubit.isQuestionCorrect()
                            ? Row(
                                mainAxisAlignment: .start,
                                children: [
                                  Container(
                                    width: 22,
                                    height: 22,
                                    padding: .all(5),
                                    decoration: BoxDecoration(
                                      color: mainGreenColor,
                                      borderRadius: BorderRadius.circular(
                                        keyboardRadius,
                                      ),
                                    ),
                                    child: SvgPicture.asset(
                                      Assets.svgsCloseIcon,
                                      colorFilter: .mode(whiteColor, .srcIn),
                                    ),
                                    // child: Icon(Icons.check, color: hexToColor(item.secondColorCode ?? defaultColor), size: isTablet?24:16),
                                  ),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: TitleText(
                                      text: "right_answer2".tr(),
                                      fontSize: 16,
                                      align: .start,
                                      color: mainGreenColor,
                                    ),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: .start,
                                children: [
                                  Container(
                                    width: 22,
                                    height: 22,
                                    padding: .all(5),
                                    decoration: BoxDecoration(
                                      color: mainRedColor,
                                      borderRadius: BorderRadius.circular(
                                        keyboardRadius,
                                      ),
                                    ),
                                    child: SvgPicture.asset(
                                      Assets.svgsCloseIcon,
                                      colorFilter: .mode(whiteColor, .srcIn),
                                    ),
                                    // child: Icon(Icons.check, color: hexToColor(item.secondColorCode ?? defaultColor), size: isTablet?24:16),
                                  ),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: TitleText(
                                      text: "wrong_answer2".tr(),
                                      fontSize: 16,
                                      align: .start,
                                      color: mainRedColor,
                                    ),
                                  ),
                                ],
                              ),
                      ),

                      GoButton(
                        fun: () => showSolutionSteps(
                          quizCubit.getCorrectAnswers(),
                          context,
                        ),
                        titleKey: "solution_steps".tr(),
                        fontSize: 12,
                        w: 110,
                        hi: 34,
                        btColor: blue50,
                        textColor: mainBlueColor,
                        icon: SvgPicture.asset(
                          Assets.svgsSolutionSteps,
                          colorFilter: .mode(mainBlueColor, .srcIn),
                        ),
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      SubTitleText(text: "need_help".tr(), fontSize: 14),
                      SizedBox(width: edge),
                      Spacer(),

                      SizedBox(
                        width: 108,
                        height: 42,
                        child: BlocBuilder<QuizCubit, QuizStates>(
                          builder: (context, state) {
                            return Stack(
                              children: [
                                Align(
                                  alignment: AlignmentDirectional.bottomStart,
                                  child: GoButton(
                                    fun: () async {
                                      final currentContext = context;

                                      if (quizCubit.hintRemainingViewCount >
                                          0) {
                                        await showSolutionHint(currentContext);
                                        quizCubit.hintFreeTryDeduct();
                                      } else {
                                        bool? result =
                                            await showWarningForDeductPoints(
                                              currentContext,
                                            );
                                        if (result == true) {
                                          await Future.delayed(
                                            const Duration(milliseconds: 500),
                                          );
                                          if (!currentContext.mounted) {
                                            return; // <-- check here
                                          }
                                          showSolutionHint(currentContext);
                                          quizCubit.deductFromPoint(
                                            learningObject.id!,
                                          );
                                        }
                                      }
                                    },
                                    titleKey: "solution_idea".tr(),
                                    w: 100,
                                    hi: 34,
                                    btColor: blue50,
                                    textColor: mainBlueColor,
                                    fontSize: 12,
                                    icon: SvgPicture.asset(Assets.svgsIdea),
                                  ),
                                ),
                                if ((quizCubit.hintRemainingViewCount) > 0)
                                  Align(
                                    alignment: AlignmentDirectional.topEnd,
                                    child: Skeletonizer(
                                      enabled: state is LoadingQuiz,
                                      child: Container(
                                        width: 36,
                                        height: 18,
                                        decoration: BoxDecoration(
                                          color: mainGreenColor,
                                          borderRadius: .circular(20),
                                        ),
                                        child: Row(
                                          crossAxisAlignment: .center,
                                          mainAxisAlignment: .center,
                                          children: [
                                            SubTitleText(
                                              text: quizCubit
                                                  .hintRemainingViewCount
                                                  .toString(),
                                              fontSize: 12,
                                              color: whiteColor,
                                            ),
                                            SizedBox(width: 2),
                                            SvgPicture.asset(
                                              Assets.svgsIdeaGift,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                else
                                  Align(
                                    alignment: AlignmentDirectional.topEnd,
                                    child: Skeletonizer(
                                      enabled: state is LoadingQuiz,
                                      child: Container(
                                        width: 36,
                                        height: 18,
                                        decoration: BoxDecoration(
                                          color: mainYellowColor,
                                          borderRadius: .circular(20),
                                        ),
                                        child: Row(
                                          crossAxisAlignment: .center,
                                          mainAxisAlignment: .center,
                                          children: [
                                            SubTitleText(
                                              text:
                                                  quizCubit
                                                      .quizResponse
                                                      ?.metadata
                                                      ?.deductionPoints
                                                      .toString() ??
                                                  "0",
                                              fontSize: 12,
                                              color: whiteColor,
                                            ),
                                            SizedBox(width: 2),
                                            SvgPicture.asset(
                                              Assets.svgsDeductionPoints,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 4),
                      Container(
                        alignment: AlignmentDirectional.bottomEnd,
                        height: 42,

                        child: GoButton(
                          fun: () => showSolutionWarning(context),
                          titleKey: "show".tr(),
                          fontSize: 12,
                          w: 70,
                          hi: 34,
                          btColor: blue50,
                          textColor: mainBlueColor,
                          icon: SvgPicture.asset(
                            Assets.svgsOpenEye,
                            colorFilter: .mode(mainBlueColor, .srcIn),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
              SizedBox(height: edge),
              if (isResultAfterAllQuiz)
                if (quizCubit.isLastQuestion())
                  Row(
                    children: [
                      PressScale(
                        onTap: () => quizCubit.previousQuestion(),
                        child: Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: secBlueColor,
                            borderRadius: .circular(radiusInput),
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new_sharp,
                            color: mainBlueColor,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: GoButton(
                          fun: () {
                            if (teacherQuiz ?? false) {
                             quizCubit.submitTeacherQuiz(learningObject.id!);
                            } else {
                              quizCubit.submitGPSQuiz(learningObject.id!);
                            }
                          },
                          titleKey: "finish_questions".tr(),
                        ),
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      if (quizCubit.currentQuestionIndex != 0)
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: GoButton(
                                  fun: () => quizCubit.previousQuestion(),
                                  titleKey: "previous_question".tr(),
                                  textColor: mainBlueColor,
                                  btColor: secBlueColor,
                                ),
                              ),
                              SizedBox(width: 8),
                            ],
                          ),
                        ),

                      Expanded(
                        child: GoButton(
                          fun: () => quizCubit.nextQuestion(),
                          titleKey: "next_question".tr(),
                        ),
                      ),
                    ],
                  )
              else
                GoButton(
                  fun: () {
                    if (quizCubit.showAnswer && !quizCubit.isLastQuestion()) {
                      quizCubit.nextQuestion();
                    } else if (quizCubit.showAnswer &&
                        quizCubit.isLastQuestion()) {
                      // debugPrint(quizCubit.bodyFactory().toString());
                      if(teacherQuiz??false){
                        quizCubit.submitTeacherQuiz(learningObject.id!);
                      }
                      else{
                        quizCubit.submitGPSQuiz(learningObject.id!);
                      }
                    } else {
                      quizCubit.saveCurrentAnswer(context);
                    }
                  },
                  titleKey: quizCubit.showAnswer
                      ? quizCubit.isLastQuestion()
                            ? "finish_questions".tr()
                            : "next_question".tr()
                      : "check_the_answer".tr(),
                  loading: state is LoadingQuiz,
                  fontSize: 14,
                  w: width.w,
                ),
            ],
          );
        },
      ),
    );
  }

  Future showSolutionHint(BuildContext context) async {
    final quizCubit = context.read<QuizCubit>();

    await showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,

      context: context,
      builder: (context) {
        return SolutionHintWidget(
          htmlText:
              quizCubit
                  .quizResponse
                  ?.questions?[quizCubit.currentQuestionIndex]
                  .answerHint ??
              "",
        );
      },
    );
  }

  Future showSolutionSteps(
    List<AnswerModel> correctAnswers,
    BuildContext context,
  ) async {
    final quizCubit = context.read<QuizCubit>();

    await showModalBottomSheet(
      isScrollControlled: true,
      isDismissible: false,

      context: context,
      builder: (context) {
        return SolutionStepsWidget(
          htmlText:
              quizCubit
                  .quizResponse
                  ?.questions?[quizCubit.currentQuestionIndex]
                  .answerSteps ??
              "",
          correctAnswers: correctAnswers,
        );
      },
    );
  }

  Future<bool?> showWarningForDeductPoints(BuildContext context) async {
    final result = await showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,

      context: context,
      builder: (context) {
        return QuizWarningWidget();
      },
    );
    return result;
  }

  void showSolutionWarning(BuildContext context) {
    final quizCubit = context.read<QuizCubit>();

    showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,
      context: context,
      builder: (context) {
        return AlertModelWidget(
          modalTitleKey: 'show_answer',
          modalSubtitleKey: 'show_answer_confirmation',
          modalWarningKey: 'show_answer_warning',
          firstButtonFunction: () {
            quizCubit.setShowAnswer();
            context.pop(); // close modal
          },
          firstButtonTextKey: 'show',
        );
      },
    );
  }
}
