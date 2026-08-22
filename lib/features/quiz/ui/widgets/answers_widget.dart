import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theming/widgets/html_latex_view.dart';
import '../../logic/quiz_cubit.dart';
import '../../logic/quiz_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AnswersWidget extends StatelessWidget {
  const AnswersWidget({super.key,required this.isRTL});
  final bool isRTL;
  @override
  Widget build(BuildContext context) {

    return Container(
      padding: .symmetric(horizontal: edge),
      width: width.w,
      child:
      BlocBuilder<QuizCubit, QuizStates>(
        builder: (context, state) {
          final cubit = context.read<QuizCubit>();
          final questions = cubit.quizResponse?.questions;
          final isLoading = state is LoadingQuiz;

          if (isLoading) {
            return Skeletonizer(
              enabled: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(4, (index) {
                  return Container(
                    width: width.w,
                    constraints: const BoxConstraints(
                      minHeight: 50,
                    ),
                    margin: EdgeInsets.symmetric(vertical: edge / 4),
                    padding: EdgeInsets.symmetric(horizontal: edge),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: SubTitleText(text: "answer data "),
                  );
                }),
              ),
            );
          }

          // Safe check if questions are null or empty
          if (questions == null || questions.isEmpty) {
            return Center(
              child: Text("No questions available"),
            );
          }

          final currentQuestionIndex = cubit.currentQuestionIndex;
          final currentQuestion = questions[currentQuestionIndex];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(currentQuestion.answers?.length ?? 0, (index) {
              final answer = currentQuestion.answers![index];
              final isCorrect = answer.isCorrect ?? false;

              return PressScale(
                onTap: () => cubit.toggleAnswer(currentQuestion.id!, answer),
                child: Container(
                  width: width.w,
                  constraints: const BoxConstraints(minHeight: 50),
                  margin: EdgeInsets.symmetric(vertical: 5),
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: blue50,
                    borderRadius: BorderRadius.circular(radiusInput),
                    border: Border.all(
                      color: getAnswerBorderColor(
                        showAnswer: cubit.showAnswer,
                        isSelected: cubit.isAnswerSelected(currentQuestion.id!, answer),
                        isCorrect: isCorrect,
                      ),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: getAnswerShapeColor(
                            showAnswer: cubit.showAnswer,
                            isSelected: cubit.isAnswerSelected(currentQuestion.id!, answer),
                            isCorrect: isCorrect,
                          ),
                        ),
                        child: TitleText(
                          fontSize: 16,
                          text: answer.letter ?? (index+1).toString(),
                          color: getAnswerTextColor(
                            showAnswer: cubit.showAnswer,
                            isSelected: cubit.isAnswerSelected(currentQuestion.id!, answer),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: HtmlLatexView(
                          htmlText: answer.answer ?? "",
                          isRTL: isRTL,

                        ),
                      ),
                      // if((answer.isCorrect??false)&&!FlavorConfig.isProd())
                      //   Text("T")
                    ],
                  ),
                ),
              );
            }),
          );
        },
      )

    );
  }
  Color getAnswerBorderColor({
    required bool showAnswer,
    required bool isSelected,
    required bool isCorrect,

  }){
    if (showAnswer) {
      // correct answer always green
      if (isCorrect) {
        return mainGreenColor;
      }

      // wrong selected answer
      if (isSelected && !isCorrect) {
        return mainRedColor;
      }

      return blue50;
    }

    // before showing answer
    if (isSelected) {
      return mainBlueColor;
    }

    return blue50;
  }
  Color getAnswerShapeColor({
    required bool showAnswer,
    required bool isSelected,
    required bool isCorrect,

  }){
    if (showAnswer) {
      // correct answer always green
      if (isCorrect) {
        return mainGreenColor;
      }

      // wrong selected answer
      if (isSelected && !isCorrect) {
        return mainRedColor;
      }

      return blue200;
    }

    // before showing answer
    if (isSelected) {
      return mainBlueColor;
    }

    return blue200;
  }


  Color getAnswerTextColor({
    required bool showAnswer,
    required bool isSelected,
  }) {
    if (!showAnswer && !isSelected) {
      return blue600; // normal state
    }

    return whiteColor;
  }
}
