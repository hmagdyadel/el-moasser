import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/custom_check_box.dart';
import 'package:el_moasser_app/core/theming/widgets/html_latex_view.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/helpers/time_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../data/models/teacher_question_model.dart';
import '../../logic/teacher_questions_cubit.dart';
import 'delete_question_bottom_sheet.dart';
import 'question_options_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class QuestionCard extends StatefulWidget {
  const QuestionCard({super.key, required this.question, this.forSelect = false, this.isGps = false, this.forRearrange = false});
  final TeacherQuestionModel question;

  final bool? forSelect;
  final bool? forRearrange;

  final bool isGps;

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  @override
  Widget build(BuildContext context) {
    final isChecked = widget.forSelect == true ? context.watch<TeacherQuestionsCubit>().isSelected(widget.question.id, isGps: widget.isGps) : widget.question.isSelected;

    return PressScale(
      onTap: widget.forSelect == true ? () => context.read<TeacherQuestionsCubit>().toggleSelection(widget.question, isGps: widget.isGps) : null,
      child: Container(
        padding: .all(edge),
        width: width.w,
        decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: .start,

              children: [
                if (widget.forRearrange ?? false) ...[
                  CircleAvatar(
                    backgroundColor: mainBlueColor,
                    child: TitleText(text: widget.question.order.toString(), color: whiteColor, fontSize: 16),
                  ),
                  SizedBox(width: 8),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .start,
                    children: [
                      TitleText(text: widget.question.head ?? "", maxLine: 5, color: mode800, fontSize: 14, align: .start),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          SvgPicture.asset(Assets.svgsTime, colorFilter: .mode(blue400, .srcIn)),
                          SizedBox(width: 4),
                          SubTitleText(text: TimeHelper.formatDuration(widget.question.duration, context), color: blue400, fontSize: 10),
                        ],
                      ),
                    ],
                  ),
                ),

                if (widget.forSelect ?? false)
                  CustomCheckBox(
                    isChecked: isChecked,
                    onChanged: (v) => context.read<TeacherQuestionsCubit>().toggleSelection(widget.question, isGps: widget.isGps),
                  ),
                  if(!widget.isGps)
                  PressScale(
                    onTap: () async{
                      final questionsCubit = context.read<TeacherQuestionsCubit>();
                      String? result=await showQuestionOptionsSheet(
                          context,question: widget.question
                      );
                     if(result=='delete'){
                       if(!context.mounted)return;
                       final deleted = await showQuestionBottomSheet(context, widget.question);
                       if(deleted==true){
                         questionsCubit.getTeacherQuestions();
                         if(context.mounted){
                           context.showSuccessToast("delete_question_successfully".tr());
                         }
                       }
                     }
                      else if(result=='copy'){
                        if(!context.mounted)return;
                        questionsCubit.duplicateQuestion(widget.question);
                        if(context.mounted){
                          context.showSuccessToast("duplicate_question_successfully".tr());
                        }
                      }
                      else if(result=='edit'){
                        if(!context.mounted)return;
                        final editResult = await context.pushNamed(Routes.addQuestion, arguments: widget.question);
                        if(editResult == true){
                          questionsCubit.getTeacherQuestions();
                        }
                      }
                    },
                    child: SvgPicture.asset(Assets.svgsDottedMenu, colorFilter: .mode(blue900, .srcIn)),
                  ),
              ],
            ),
            SizedBox(height: 4),
            SizedBox(
              width: width.w,
              child: HtmlLatexView(htmlText: widget.question.body ?? "", ),
            ),
            SizedBox(height: 6),

            LayoutBuilder(
              builder: (context, constraints) {
                final halfWidth = (constraints.maxWidth - 12) / 2;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children:
                      widget.question.choicesList?.asMap().entries.map((entry) {
                        final index = entry.key;
                        final choice = entry.value;
                        final isLong = (choice.answer?.length ?? 0) > 18; // choose your threshold

                        return Container(
                          width: isLong ? constraints.maxWidth : halfWidth,
                          padding: .all(8),
                          decoration: BoxDecoration(
                            color: blue100,
                            borderRadius: .circular(10),
                            border: .all(color: choice.isCorrect ? mainGreenColor : blue100),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 25,
                                height: 25,

                                alignment: .center,
                                decoration: BoxDecoration(shape: .circle, color: choice.isCorrect ? mainGreenColor : blue300),
                                child: SubTitleText(text: choice.sortOrder?.toString() ?? (index + 1).toString(), fontSize: 12, color: choice.isCorrect ? whiteColor : blue900),
                              ),
                              const SizedBox(width: 8),
                            Expanded(child: HtmlLatexView(htmlText: choice.answer ?? ""))
                            //   Expanded(
                            //     child: SubTitleText(text: choice.answer ?? "", fontSize: 12, align: .start, color: mode800, textOverflow: TextOverflow.ellipsis),
                            //   ),
                             ],
                          ),
                        );
                      }).toList() ??
                      [],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
