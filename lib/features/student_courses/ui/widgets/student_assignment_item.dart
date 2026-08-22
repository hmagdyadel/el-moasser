import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/time_helper.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../teacher_homework/data/model/homework_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/student_assignments_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class StudentAssignmentItem extends StatelessWidget {
  final HomeworkItemModel item;

  const StudentAssignmentItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () async {
        final result = await context.pushNamed(
          Routes.studentHomeworkDetailsScreen,
          arguments: item,
        );
        if (result == true && item.courseId != null) {
          if (context.mounted) {
            context.read<StudentAssignmentsCubit>().getStudentAssignments(item.courseId!);
          }
        }
      },
      child: (item.studentStatus == "respond")
          ? Container(
              padding: EdgeInsets.all(edge * 0.8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(radiusInput),
                color: blue50,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TitleText(
                              text: item.name ?? "",
                              fontSize: 16,
                              color: mainBlueColor,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(Assets.svgsHomeWorkIcon),
                                SizedBox(width: 4),
                                SubTitleText(
                                  text: item.formattedDateRange,
                                  color: blue400,
                                  fontSize: 14,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SvgPicture.asset(Assets.svgsSolvedHomework),
                    ],
                  ),
                  Divider(color: blue100, thickness: 1),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(Assets.svgsSuccessIcon),
                          SizedBox(width: edge * 0.4),
                          SubTitleText(
                            text: "assignment_sent_successfully".tr(),
                            color: mainGreenColor,
                            fontSize: 14,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            )
          : Container(
              padding: EdgeInsets.all(edge * 0.8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(radiusInput),
                color: blue50,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TitleText(
                              text: item.name ?? "",
                              fontSize: 16,
                              color: mainBlueColor,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(Assets.svgsHomeWorkIcon),
                                SizedBox(width: 4),
                                SubTitleText(
                                  text: item.formattedDateRange,
                                  color: blue400,
                                  fontSize: 14,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Builder(
                        builder: (context) {
                          // Same countdown the exams tab uses: days while far
                          // out, then hours, then minutes, then "expired".
                          final remaining = TimeHelper.getTimeRemaining(item.endDate, context);
                          final urgent = remaining.isLessThanDay || item.isExpired;
                          return Container(
                            padding: EdgeInsets.symmetric(vertical: edge * 0.15, horizontal: edge * 0.4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(radiusInput * 2.1),
                              color: urgent ? secondRedColor : blue100,
                            ),
                            child: SubTitleText(text: remaining.text, fontSize: 12, color: urgent ? mainRedColor : blue400,),
                          );
                        },
                      ),
                    ],
                  ),
                  Divider(color: blue100, thickness: 1),
                  Row(
                    children: [
                      SvgPicture.asset(
                        Assets.svgsSuccessGray,
                      ),
                      SizedBox(width: edge * 0.4),
                      SubTitleText(
                        text: "not_sent_yet".tr(),
                        color: blue800,
                        fontSize: 14,
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
