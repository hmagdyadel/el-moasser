import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/routing/route_arguments.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/model/homework_model.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showEditHomeworkBottomSheet(BuildContext context, {required HomeworkItemModel homeworkDetails, required List<TeacherCoursesModel> initialCourses, VoidCallback? onEdited}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _EditHomeworkBottomSheet(homeworkDetails: homeworkDetails, initialCourses: initialCourses, onEdited: onEdited),
  );
}

class _EditHomeworkBottomSheet extends StatefulWidget {
  final HomeworkItemModel homeworkDetails;
  final List<TeacherCoursesModel> initialCourses;
  final VoidCallback? onEdited;

  const _EditHomeworkBottomSheet({required this.homeworkDetails, required this.initialCourses, this.onEdited});

  @override
  State<_EditHomeworkBottomSheet> createState() => _EditHomeworkBottomSheetState();
}

class _EditHomeworkBottomSheetState extends State<_EditHomeworkBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ClipRRect(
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
              SizedBox(height: edge * 0.4),
              TitleText(text: "edit_assignment_data".tr(), fontSize: 18, color: blue800),
              SizedBox(height: edge * 0.4),
              PressScale(
                onTap: () async {
                  final result = await context.pushNamed(Routes.editHomework, arguments: EditHomeworkArgs(homeworkDetails: widget.homeworkDetails, editAllCourses: false, initialCourses: widget.initialCourses));
                  if (result == true) widget.onEdited?.call();
                },
                child: Container(
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          TitleText(text: "current_course".tr(), fontSize: 16, color: blue900),
                          SizedBox(height: edge * 0.5),
                          SubTitleText(text: "edit_current_course_only".tr(), fontSize: 14, color: blue800),
                        ],
                      ),
                      Transform.rotate(
                        angle: context.locale.languageCode == "ar" ? 0 : 3.14,
                        child: SvgPicture.asset(
                          Assets.svgsGoArrow,
                          colorFilter: ColorFilter.mode(blue800, BlendMode.srcIn),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 0.4),
              PressScale(
                onTap: () async {
                  final result = await context.pushNamed(Routes.editHomework, arguments: EditHomeworkArgs(homeworkDetails: widget.homeworkDetails, editAllCourses: true, initialCourses: widget.initialCourses));
                  if (result == true) widget.onEdited?.call();
                },
                child: Container(
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          TitleText(text: "all_courses".tr(), fontSize: 16, color: blue900),
                          SizedBox(height: edge * 0.5),
                          SubTitleText(
                            text: "edit_all_sent_courses".tr(),
                            fontSize: 14,
                            color: blue800,
                            maxLines: 2,
                          ),
                        ],
                      ),
                      Transform.rotate(
                        angle: context.locale.languageCode == "ar" ? 0 : 3.14,
                        child: SvgPicture.asset(
                          Assets.svgsGoArrow,
                          colorFilter: ColorFilter.mode(blue800, BlendMode.srcIn),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 1.2),
            ],
          ),
        ),
      ),
    );
  }
}
