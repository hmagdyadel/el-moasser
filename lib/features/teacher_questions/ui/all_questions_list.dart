import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/public_tab_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../logic/teacher_questions_cubit.dart';
import '../logic/teacher_questions_state.dart';
import 'gps_questions.dart';
import 'teacher_questions.dart';
import '../../../core/helpers/time_helper.dart';

class AllQuestionsList extends StatelessWidget {

  const AllQuestionsList({super.key,required this.subjectId,required this.treesIds,required this.randomSorting});
  final String subjectId;
  final bool randomSorting;
  final List<String> treesIds;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(
        backGroundColor: whiteColor, x: false, backBt: true, title: "exam_questions".tr(),

      ),
      body: PublicTabBar(
          tabs: [
            'gps_question_bank'.tr(),
            'my_questions'.tr(),
          ],
          widgets: [
            GpsQuestions(subjectId: subjectId,treesIds: treesIds,),
            TeacherQuestions(forSelect: true,)
          ]
      ),
      bottomNavigationBar: BlocBuilder<TeacherQuestionsCubit, TeacherQuestionsState>(
        builder: (context, state) {
          final cubit = context.read<TeacherQuestionsCubit>();
          final count = cubit.selectedCount;
          final duration = cubit.selectedDuration;

          return AnimatedSlide(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            offset: count == 0 ? const Offset(0, 1) : Offset.zero,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: count == 0 ? 0 : 1,
              child: count == 0
                  ? const SizedBox(height: 0)
                  : Container(
                padding: EdgeInsets.symmetric(
                  vertical: edge * 1.2,
                  horizontal: edge,
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: blue100),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: SubTitleText(
                            text: 'selected_questions_and_duration'
                                .tr(args: ['$count', TimeHelper.formatDuration(duration, context)]),
                            color: blue500,
                            fontSize: 14,
                            align: TextAlign.start,
                          ),
                        ),
                        GestureDetector(
                          onTap: cubit.deselectAll,
                          child: SubTitleText(
                            text: "deselect_all".tr(),
                            color: mainRedColor,
                            fontSize: 14,
                            align: TextAlign.start,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: edge),
                    GoButton(
                      fun: ()async {
                        if(randomSorting)
                        {
                          context.pop({
                            'gps': cubit.selectedGpsQuestionsList,
                            'teacher': cubit.selectedTeacherQuestionsList,
                            'duration': cubit.selectedDuration,
                          });
                        }
                        else{

                         await context.pushNamed(
                            Routes.rearrangeQuestionsList,
                            arguments: cubit,
                          );
                         if(!context.mounted)return;
                         context.pop({
                           'gps': cubit.selectedGpsQuestionsList,
                           'teacher': cubit.selectedTeacherQuestionsList,
                           'duration': cubit.selectedDuration,
                         });
                        }
                      },
                      titleKey: "next".tr(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
