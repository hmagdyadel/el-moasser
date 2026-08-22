
import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import '../logic/quiz_cubit.dart';
import '../logic/quiz_states.dart';
import '../../../core/theming/widgets/alert_model_widget.dart';
import 'widgets/answers_widget.dart';
import 'widgets/control_buttons.dart';
import 'widgets/question_widget.dart';
import 'widgets/quiz_appbar.dart';
import 'widgets/quiz_progress.dart';

class QuizLandingScreen extends StatefulWidget {
  const QuizLandingScreen({
    super.key,
    required this.isResultAfterAllQuiz,
    required this.learningObject,
  //  required this.isRTL,
     this.teacherQuiz,
  });
  final LearningObjectModel learningObject;
  //final  QuizResponse quiz;
  final bool isResultAfterAllQuiz;
//  final bool isRTL;
  final bool? teacherQuiz;

  @override
  State<QuizLandingScreen> createState() => _QuizLandingScreenState();
}

class _QuizLandingScreenState extends State<QuizLandingScreen> {
  late final quizCubit = context.read<QuizCubit>();

  @override
  Widget build(BuildContext context) {

    return Directionality(

        textDirection: widget.learningObject.lang=='ar'?TextDirection.rtl:.ltr,
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;

            await _onWillPop();
          },
          child: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).padding.top),
                  QuizAppbar(
                    lo: widget.learningObject,
                    teacherQuiz: widget.teacherQuiz??false,
                    onTimeOutFinish: () {
                      quizCubit.isTimeOut = false;

                      bool isSuccess = false;
                      quizCubit.state.maybeWhen(
                        successSubmitted: (_) => isSuccess = true,
                        orElse: () => isSuccess = false,
                      );

                  if (isSuccess) {
                    final arguments = {
                      "isResultAfterAllQuiz": widget.isResultAfterAllQuiz,
                      "lo": widget.learningObject,
                      "quizResult": quizCubit.quizResult,
                      "teacherQuiz": widget.teacherQuiz ?? false,
                    };
                    context.pushNamed(Routes.quizEndScreen,arguments: arguments).then((value) {
                      if (value != 'retry') {
                        if (context.mounted) {
                          context.pop(quizCubit.quizResult?.incorrectCount==0);
                        }
                      }
                    });
                  }
                },
              ),
              SizedBox(height: edge / 2),
              QuizProgress(isResultAfterAllQuiz: widget.isResultAfterAllQuiz,),
              SizedBox(height: edge / 2),
              Divider(color: blue100),
              SizedBox(height: edge / 2),
              QuestionWidget(),
              SizedBox(height: edge),
              AnswersWidget(isRTL: widget.learningObject.lang=='ar',),
              BlocListener<QuizCubit, QuizStates>(
                listener: (context, state){
                  state.whenOrNull(
                    errorQuiz: (error){
                      context.showErrorToast(error);
                    },
                    successSubmitted: (response){
                      if (quizCubit.isTimeOut) return;
                      final arguments = {
                        "isResultAfterAllQuiz":widget. isResultAfterAllQuiz,
                        "lo": widget.learningObject,
                        "quizResult": response,
                        "teacherQuiz": widget.teacherQuiz ?? false,
                      };

                      context.pushNamed(Routes.quizEndScreen,arguments: arguments).then((value) {
                        if (value != 'retry') {
                          if (context.mounted) {
                            context.pop(quizCubit.quizResult?.incorrectCount==0);
                          }
                        }
                      });
                    }
                  );
                } ,
                child: SizedBox.shrink(),
              )
            ],
          ),
        ),
        bottomNavigationBar:Directionality(
            textDirection: context.locale.languageCode=='ar'?TextDirection.rtl:.ltr,
            child: ControlButtons(
              learningObject: widget.learningObject,
              teacherQuiz: widget.teacherQuiz,
              isResultAfterAllQuiz: widget.isResultAfterAllQuiz,
            )
        ),
      ),
    )
    );
  }

  Future<void> _onWillPop() async {
    if (!mounted) return;
    await showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,
      context: context,
      builder: (context) {
        return AlertModelWidget(
          modalTitleKey: 'exit_evaluation_title',
          modalSubtitleKey: 'exit_evaluation_confirm',
          modalWarningKey: 'exit_evaluation_warning',
          firstButtonTextKey: 'exit',
          firstButtonFunction: () {
            quizCubit.resetAll();
            context.pop(); // close modal
            this.context.pop(false);
          //  context.pop();
          },
        );
      },
    );
  }

}
