
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../logic/quiz_cubit.dart';
import '../../logic/quiz_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class QuizProgress extends StatelessWidget {
  const QuizProgress({super.key,required this.isResultAfterAllQuiz});
  final bool isResultAfterAllQuiz;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: edge),
      height: 20,
      child: BlocBuilder<QuizCubit, QuizStates>(
        builder: (context, state) {
          final isLoading = state is LoadingQuiz;

          final questions = cubit.quizResponse?.questions;

          // 👇 fake data when loading
          final itemsCount = isLoading ? 6 : (questions?.length ?? 0);

          return Skeletonizer(
            enabled: state is LoadingQuiz,
            child: Row(
              mainAxisAlignment: .spaceBetween,
              spacing: 4,
              children: List.generate(itemsCount, (index) {
                bool isCurrentQuestion = cubit.currentQuestionIndex == index && !isLoading;
                bool willBeGrey = (isCurrentQuestion||index>cubit.currentQuestionIndex);
                return Expanded(
                  // Only the active pill carries the "3/10" label, so it needs
                  // more room than a plain segment: at ten questions an equal
                  // share is narrower than the label, which wrapped onto a
                  // second line and broke the bar.
                  flex: isCurrentQuestion ? 2 : 1,
                  child: PressScale(
                    onTap: (){
                      if(isResultAfterAllQuiz){
                        cubit.setCurrentIndex(index);
                      }
                    },
                    child: Container(
                        height:isCurrentQuestion?20: 8,
                        padding: isCurrentQuestion ? const EdgeInsets.symmetric(horizontal: 4) : EdgeInsets.zero,
                        decoration: BoxDecoration(
                          color:willBeGrey?blue100:getColor(cubit,index), // you can use index here if needed
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: .center,
                        child: isCurrentQuestion
                            // Belt and braces: however many questions a quiz has,
                            // the label shrinks to fit rather than wrapping.
                            ? FittedBox(
                                fit: BoxFit.scaleDown,
                                child: SubTitleText(
                                  text: "${cubit.currentQuestionIndex + 1}/${questions?.length ?? 0}",
                                  fontSize: 12,
                                  color: blue800,
                                  maxLines: 1,
                                ),
                              )
                            : SizedBox.shrink()
                    ),
                  )
                );
              }),
            ),
          );
        },
      ),
    );
  }
  Color getColor(QuizCubit cubit, int index){
    if(isResultAfterAllQuiz) {
      if(cubit.hasAnswer(cubit.quizResponse?.questions?[index].id??"")) {
        return mainBlueColor;
      } else {
        return mainYellowColor;
      }
    } else{
      if(cubit.isQuestionCorrect(index: index))
      {
        return mainGreenColor;
      }
      else{
        return mainRedColor;
      }
    }
  }
}
