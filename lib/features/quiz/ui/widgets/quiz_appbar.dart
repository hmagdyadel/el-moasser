import 'dart:async';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../generated/assets.dart';
import '../../logic/quiz_cubit.dart';
import '../../logic/quiz_states.dart';
import '../../../../core/theming/widgets/alert_model_widget.dart';

class QuizAppbar extends StatefulWidget {
  const QuizAppbar({super.key, required this.lo,required this.teacherQuiz, required this.onTimeOutFinish});
  final LearningObjectModel lo;
  final bool teacherQuiz;
  final VoidCallback onTimeOutFinish;
 // final int? time;

  @override
  State<QuizAppbar> createState() => _QuizAppbarState();
}

class _QuizAppbarState extends State<QuizAppbar> {

  Timer? _timer;
  late final cubit=context.read<QuizCubit>();

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    // The timer only runs on the first attempt; correcting wrong answers is untimed.
    if (cubit.isCorrectionMode) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (cubit.reminingDurationForCurrentQuiz > 0) {
        setState(() {
          cubit.reminingDurationForCurrentQuiz--;
        });
      } else if (_isQuizRunning) {
        timer.cancel();
        showEntTimerModel(widget.teacherQuiz,widget.lo.id!);
      }
    });
  }

  /// Zero seconds left only means the time ran out while a quiz is loaded and
  /// actually timed.
  ///
  /// Leaving the quiz resets the cubit, which zeroes the countdown, and this
  /// ticker keeps running until the route finishes popping — so a tick landing
  /// in between used to submit the attempt and drop "exam time is over" on top
  /// of the screen the student had just gone back to. The countdown reads zero
  /// before the quiz arrives as well: a teacher quiz is fetched as its screen
  /// is pushed, so the first tick would otherwise expire it while it was still
  /// loading.
  bool get _isQuizRunning => cubit.quizResponse != null && cubit.quizDuration > 0;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuizCubit, QuizStates>(
      listener: (context, state) {
        state.whenOrNull(

          successSubmitted: (_) {
            _timer?.cancel();
          },
          successQuiz: (_) {
            if (_timer == null || !_timer!.isActive) {
              if (cubit.reminingDurationForCurrentQuiz > 0) {
                _startTimer();
              }
            }
          },

        );
      },
      builder: (context,state){
        return Row(
          children: [
            SizedBox(width: edge,),
            XButton(onTap:()=>showExitModel()),
            SizedBox(width: 9,),
            Expanded(child: TitleText(text: widget.lo.name!, color: mainBlueColor, fontSize: 16, align: .start,),),
            if (!cubit.isCorrectionMode)
            Container(
              padding: .symmetric(
                vertical: 6,
                horizontal: 12,
              ),
              decoration: BoxDecoration(
                borderRadius: .circular(keyboardRadius),
                color:getRemainingTimeColor(
                  remainingSeconds: cubit.reminingDurationForCurrentQuiz,
                  totalSeconds: cubit.quizDuration,
                  isLoading: state is LoadingQuiz,
                ),
              ),
              alignment: .center,
              child: Row(
                children: [
                  BlocBuilder<QuizCubit, QuizStates>(
                    builder: (context, state) {
                      return Skeletonizer(
                        enabled: state is LoadingQuiz,
                        child: SubTitleText(
                          text: cubit.reminingDurationForCurrentQuiz.toHMS(),
                          color:getRemainingTimeTextColor(
                              remainingSeconds: cubit.reminingDurationForCurrentQuiz,
                              totalSeconds: cubit.quizDuration,
                            isLoading: state is LoadingQuiz,
                          ),
                          fontSize: 16,
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 4,),
                  getRemainingTimeWidget(
                      remainingSeconds: cubit.reminingDurationForCurrentQuiz,
                      totalSeconds: cubit.quizDuration,
                    isLoading: state is LoadingQuiz,
                  )
                ],
              ),
            ),
            SizedBox(width: edge,),

          ],
        );
      },
    );
  }


  void showExitModel(){
    showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,
        context: context,
      builder: (context){
        return AlertModelWidget(
          modalTitleKey: 'exit_evaluation_title',
          modalSubtitleKey: 'exit_evaluation_confirm',
          modalWarningKey: 'exit_evaluation_warning',
          firstButtonFunction: (){
            context.read<QuizCubit>().resetAll();
            context.pop(); // close modal
            this.context.pop(false);
            //context.pop(); // close modal


          },
          firstButtonTextKey: 'exit' ,);
      }
    );
  }
  void showEntTimerModel(bool isTeacherQuiz,String id){
    cubit.isTimeOut = true;
    if(isTeacherQuiz)
      {
        cubit.submitTeacherQuiz(id);
      }else{
      cubit.submitGPSQuiz(id);
    }
    showModalBottomSheet(
        isScrollControlled: false,
        isDismissible: false,
        context: context,
        builder: (context){
          return AlertModelWidget(
            modalTitleKey: 'exam_time_over',
            modalSubtitleKey: 'exam_time_over_hint',
            modalWarningKey: '',
            backBtn: false,
            firstButtonFunction: (){
              context.pop();
              widget.onTimeOutFinish();
            },
            firstButtonTextKey: 'finish'
            ,);
        }
    );
  }
  Color getRemainingTimeColor({
    required int remainingSeconds,
    required int totalSeconds,
    required bool isLoading,
  }) {
    if (isLoading) return blue50;

    if (remainingSeconds > totalSeconds / 4) {
      return blue50;
    } else if (remainingSeconds > totalSeconds / 8) {
      return secOrangeColor;
    } else {
      return secondRedColor;
    }
  }
  Color getRemainingTimeTextColor({
    required int remainingSeconds,
    required int totalSeconds,
    required bool isLoading,
  }) {
    if (isLoading) return blue900;

    if (remainingSeconds > totalSeconds / 4) {
      return blue900;
    } else if (remainingSeconds > totalSeconds / 8) {
      return mainOrangeColor;
    } else {
      return mainRedColor;
    }
  }
  Widget getRemainingTimeWidget({
    required int remainingSeconds,
    required int totalSeconds,
    required bool isLoading,
  }) {
    if (isLoading || remainingSeconds > totalSeconds / 4) {
      return SvgPicture.asset(
        Assets.svgsTime,
        width: 20,
        height: 20,
        colorFilter: const ColorFilter.mode(
          blue900,
          BlendMode.srcIn,
        ),
      );
    } else if (remainingSeconds > totalSeconds / 8) {
      return Lottie.asset(
        Assets.lottieOrangeTimer,
        width: 25,
        height: 25,
      );
    } else {
      return Lottie.asset(
        Assets.lottieRedTimer,
        width: 25,
        height: 25,
      );
    }
  }
}
