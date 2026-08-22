import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/di/dependency_injection.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:el_moasser_app/features/quiz/data/models/quiz_submit_response_model.dart';
import 'package:el_moasser_app/features/quiz/logic/quiz_cubit.dart';
import 'package:el_moasser_app/features/quiz/logic/quiz_states.dart';
import 'package:el_moasser_app/features/quiz/ui/widgets/line_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showParentQuizChartBottomSheet(BuildContext context, LearningObjectModel learningObject) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider(
      create: (context) => getIt<QuizCubit>()..getQuizLastAttempts(learningObject.id ?? ''),
      child: _ParentQuizChartBottomSheet(learningObject: learningObject),
    ),
  );
}

class _ParentQuizChartBottomSheet extends StatelessWidget {
  final LearningObjectModel learningObject;

  const _ParentQuizChartBottomSheet({required this.learningObject});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(radius * 1.5),
        topRight: Radius.circular(radius * 1.5),
      ),
      child: Container(
        padding: EdgeInsets.all(edge),
        color: whiteColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DragHandle(),
            SizedBox(height: edge * 0.7),
            TitleText(text: "training_attempts".tr(), color: mainBlueColor, fontSize: 18),
            SizedBox(height: edge * 0.7),
            SubTitleText(text: "training_attempts_hint".tr(), color: blue800, fontSize: 16),
            SizedBox(height: edge * 0.8),
            BlocBuilder<QuizCubit, QuizStates>(
              builder: (context, state) {
                return state.maybeWhen(
                  loadingQuiz: () =>  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40.0),
                      child: CircularProgressIndicator(color: mainBlueColor),
                    ),
                  ),
                  successQuiz: (data) {
                    if (data is QuizSubmitResponseModel) {
                      final attempts = data.previousSolveAttempts ?? [];
                      final maxGrade = (data.maxDegree != null && data.maxDegree! > 0) ? data.maxDegree! : 10;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [ChartContainer(previousSolveAttemptsModel: attempts, maxGrade: maxGrade)],
                      );
                    }
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: SubTitleText(text: "unexpected_error".tr()),
                      ),
                    );
                  },
                  errorQuiz: (message) => Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: SubTitleText(text: message.isNotEmpty ? message : "unexpected_error".tr()),
                    ),
                  ),
                  orElse: () =>  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40.0),
                      child: CircularProgressIndicator(color: mainBlueColor),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: edge),
          ],
        ),
      ),
    );
  }
}
