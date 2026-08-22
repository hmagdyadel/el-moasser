import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/features/quiz/data/models/quiz_submit_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/alert_model_widget.dart';
import '../../../core/theming/widgets/loader.dart' show Loader;
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import '../logic/quiz_cubit.dart';
import '../logic/quiz_states.dart';
import 'widgets/line_chart.dart';
import 'widgets/shareable_quiz_result_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class QuizEndScreen extends StatefulWidget {
  const QuizEndScreen({
    super.key,
    required this.quizResult,
    required this.isResultAfterAllQuiz,
    required this.learningObject,
    this.teacherQuiz = false,
  });

  final QuizSubmitResponseModel quizResult;
  final LearningObjectModel learningObject;
  final bool isResultAfterAllQuiz;

  /// Course (teacher) quizzes can't be retried, so the "correct errors" action
  /// is replaced with a plain back button.
  final bool teacherQuiz;

  @override
  State<QuizEndScreen> createState() => _QuizEndScreenState();
}

class _QuizEndScreenState extends State<QuizEndScreen> {

  bool _isSharing = false;


  QuizSubmitResponseModel get _result {
    final cubit = context.read<QuizCubit>();
    if (cubit.quizResult != null) {
      return cubit.quizResult!;
    }
    return cubit.state.maybeWhen(
      successSubmitted: (data) => data,
      successQuiz: (data) => data is QuizSubmitResponseModel ? data : widget.quizResult,
      orElse: () => widget.quizResult,
    );
  }

  List<PreviousSolveAttemptsModel> get _attempts =>
      (_result.previousSolveAttempts ?? []).reversed.toList();

  Future<void> _shareResult() async {
    if (_isSharing) return;
    setState(() => _isSharing = true);

    final result = _result;
    try {
      final image = await shareableQuizResultImage(
        attempts: _attempts,
        maxGrade: result.maxDegree ?? 0,
        correctCount: result.correctCount ?? 0,
        incorrectCount: result.incorrectCount ?? 0,
        isRtl: context.locale.languageCode == 'ar',
      );
      await SharePlus.instance.share(
        ShareParams(previewThumbnail: image, files: [image]),
      );
    } catch (_) {
      if (mounted) context.showErrorToast("unexpected_error".tr());
    } finally {
      if (mounted) setState(() => _isSharing = false);
    }
  }

  Widget _buildChartSection() {
    return BlocBuilder<QuizCubit, QuizStates>(
      builder: (context, state) {
        return state.maybeWhen(
          loadingQuiz: () => const Center(child: CircularProgressIndicator(color: whiteColor)),
          orElse: () {
            final attempts = _attempts;
            if (attempts.isEmpty) return const SizedBox.shrink();
            return ChartContainer(
              previousSolveAttemptsModel: attempts,
              maxGrade: _result.maxDegree ?? 0,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    final quizCubit = context.read<QuizCubit>();
    final isFullMark = (result.incorrectCount ?? widget.quizResult.incorrectCount ?? 0) == 0;

    // Nothing left to correct is not the same as having sat a clean exam: a
    // correction round only exists because the first attempt had wrong
    // answers, and that attempt is what the student was graded on. The layout
    // below still follows [isFullMark], since there is genuinely nothing left
    // to fix, but the celebration follows the exam itself.
    final bool answeredAllCorrectly = isFullMark && !quizCubit.isCorrectionMode;

    final double percentage = result.maxDegree! > 0
        ? (result.userDegree ?? 0) / result.maxDegree!
        : 0;
    final String lottie = percentage == 1 && answeredAllCorrectly
        ? Assets.lottieQuizFinishFullMark
        : percentage > 0
        ? Assets.lottieQuizFinishFinishedB
        : Assets.lottieQuizFinishError;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: mainBlueColor,
        body: Stack(
          children: [
            Container(
              width: width.w,
              height: 300.h,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage(Assets.imagesLoginBackground), fit: BoxFit.cover),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                padding: .symmetric(horizontal: edge),
                constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height * 0.55),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: MediaQuery.of(context).padding.top),
                    Row(
                      mainAxisAlignment: .start,
                      children: [
                        XButton(
                          onTap: () {
                            if (isFullMark) {
                              context.pop();
                            } else {
                              showExitModel(context);
                            }
                          },
                          backgroundColor: whiteColor.withAlpha(80),
                          iconColor: whiteColor,
                        ),
                      ],
                    ),
                    SizedBox(height: edge / 2),
                    TitleText(
                      text: isFullMark ? "training_finished".tr() : "some_errors".tr(),
                      fontSize: 24,
                      color: whiteColor,
                      align: TextAlign.center,
                      maxLine: 2,
                    ),
                    SizedBox(height: edge / 2),

                    Lottie.asset(
                      lottie,
                      width: 280,
                      height: 250,
                    ),
                    isFullMark
                        ? Column(
                            children: [
                              // Claimed only for an attempt that was actually
                              // answered correctly, not for one whose errors
                              // were fixed afterwards.
                              if (answeredAllCorrectly) ...[
                                TitleText(text: "all_answers_correct".tr(), color: whiteColor, fontSize: 20),
                                SizedBox(height: edge),
                              ],
                              SubTitleText(text: "training_completed".tr(), color: whiteColor),

                              SizedBox(height: edge),
                              SizedBox(width: width.w, height: 190, child: _buildChartSection()),
                              SizedBox(height: edge),
                              Row(
                                children: [
                                  Expanded(
                                    child: GoButton(
                                      fun: () => context.pop(),
                                      titleKey: "back_subject".tr(),
                                      btColor: whiteColor,
                                      textColor: mainBlueColor,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  PressScale(
                                    onTap: _shareResult,
                                    child: Container(
                                      width: 55,
                                      height: 55,
                                      padding: .all(12),
                                      decoration: BoxDecoration(
                                        color: whiteColor.withAlpha(50),
                                        borderRadius: .circular(radiusInput),
                                      ),
                                      child: _isSharing
                                          // SpinKitThreeBounce lays its dots out
                                          // across size * 1.5, and the padding
                                          // leaves only 31px inside the button.
                                          ? Loader(color: whiteColor, size: 18)
                                          : SvgPicture.asset(
                                              Assets.svgsShare,
                                              colorFilter: .mode(whiteColor, .srcIn),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              SubTitleText(
                                text: "errors_remaining".tr(
                                  args: [(result.incorrectCount ?? 0).toString()],
                                ),
                                color: whiteColor,
                              ),
                              SizedBox(height: edge / 2),
                              Row(
                                children: [
                                  SizedBox(width: edge),
                                  Expanded(
                                    child: Container(
                                      height: 55,
                                      decoration: BoxDecoration(
                                        color: mainGreenColor,
                                        borderRadius: .circular(radiusInput),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: .center,
                                        children: [
                                          CircleAvatar(
                                            radius: 12,
                                            backgroundColor: whiteColor,
                                            child: SubTitleText(
                                              text: (result.correctCount ?? 0).toString(),
                                              color: mainGreenColor,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          TitleText(
                                            text: "right_answer2".tr(),
                                            color: whiteColor,
                                            fontSize: 14,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: edge),
                                  Expanded(
                                    child: Container(
                                      height: 55,
                                      decoration: BoxDecoration(
                                        color: mainRedColor,
                                        borderRadius: .circular(radiusInput),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: .center,
                                        children: [
                                          CircleAvatar(
                                            radius: 12,
                                            backgroundColor: whiteColor,
                                            child: SubTitleText(
                                              text: (result.incorrectCount ?? 0).toString(),
                                              color: mainGreenColor,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          TitleText(
                                            text: "wrong_answer2".tr(),
                                            color: whiteColor,
                                            fontSize: 14,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: edge),
                                ],
                              ),
                              SizedBox(height: edge),
                              SizedBox(width: width.w, height: 190, child: _buildChartSection()),
                              SizedBox(height: edge),
                              widget.teacherQuiz
                                   ? GoButton(
                                      fun: () => context.pop(true),
                                      w: width.w,
                                      titleKey: "back_subject".tr(),
                                      btColor: whiteColor,
                                      textColor: mainBlueColor,
                                    )
                                  : GoButton(
                                      fun: () {
                                        quizCubit.setNewQuiz(result.incorrectQuestionIds ?? widget.quizResult.incorrectQuestionIds ?? []);
                                        context.pop('retry');
                                      },
                                      w: width.w,
                                      titleKey: "correct_errors".tr(),
                                      btColor: whiteColor,
                                      textColor: mainBlueColor,
                                    ),
                            ],
                          ),
                    //   if (arguments.title?.isNotEmpty ?? false)
                    //     Padding(
                    //       padding: EdgeInsets.symmetric(horizontal: edge),
                    //       child: TitleText(
                    //         text: arguments.title.toString(),
                    //         fontSize: 20,
                    //         color: whiteColor,
                    //         maxLine: 2,
                    //       ),
                    //     ),
                    //   SizedBox(height: edge * 1.5),
                    //   if (arguments.subtitle?.isNotEmpty ?? false)
                    //     Padding(
                    //       padding: EdgeInsets.symmetric(horizontal: edge),
                    //       child: SubTitleText(
                    //         text: arguments.subtitle.toString(),
                    //         color: whiteColor,
                    //       ),
                    //     ),
                    //
                    Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showExitModel(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,
      context: context,
      builder: (context) {
        return AlertModelWidget(
          modalTitleKey: 'exit_before_correction_title',
          modalSubtitleKey: 'exit_before_correction_confirm',
          modalWarningKey: 'exit_before_correction_warning',
          firstButtonFunction: () {
            context.read<QuizCubit>().resetAll();
            context.pop(); // close modal
            context.pop(false);
          },
          firstButtonTextKey: 'exit',
        );
      },
    );
  }
}
