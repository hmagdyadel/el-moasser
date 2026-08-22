
import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theming/widgets/html_latex_view.dart';
import '../../data/models/question_model.dart';
import '../../logic/quiz_cubit.dart';
import '../../logic/quiz_states.dart';
class QuestionWidget extends StatelessWidget {
  const QuestionWidget({super.key});

  @override
  Widget build(BuildContext context) {


    return Container(
      padding: .symmetric(horizontal: edge),
      width: width.w,
      child:
      BlocBuilder<QuizCubit, QuizStates>(
        builder: (context, state) {
          final cubit=context.read<QuizCubit>();
          final currentQuestionIndex=cubit.currentQuestionIndex;
          final currentQuestion=(cubit.quizResponse?.questions?.isNotEmpty??false)?
          cubit.quizResponse!.questions![currentQuestionIndex]:QuestionModel();
          final isLoading=state is LoadingQuiz;
          return Skeletonizer(
            enabled:isLoading ,
            child:Column(
              crossAxisAlignment: .start,
              children: [
                TitleText(text: currentQuestion.head??"",fontSize: 20,color: mode800,maxLine: 3,align: .start,),
                SizedBox(height: edge,),
                isLoading?
                    SubTitleText(text: "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص ...",align: .start,):
                //HtmlLatexView(htmlText: htmlForTestFromKhaled,)
             HtmlLatexView(htmlText: currentQuestion.body??"",)

              ],
            ),
          );
        },
      )

    );
  }
}
