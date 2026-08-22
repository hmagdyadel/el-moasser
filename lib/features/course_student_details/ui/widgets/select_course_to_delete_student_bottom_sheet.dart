import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/drag_handle.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../logic/course_student_details_cubit.dart';
import 'confirm_delete_student_from_course_bottom_sheet.dart';
import 'package:el_moasser_app/core/models/subscribers_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showSelectCourseToDeleteStudentBottomSheet(
  BuildContext context, {
  required SubscriberModel subscriber,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
        value: context.read<CourseStudentDetailsCubit>(),
        child: _SelectCourseToDeleteStudentBottomSheet(subscriber: subscriber),
      ),
  );
}

class _SelectCourseToDeleteStudentBottomSheet extends StatefulWidget {
  final SubscriberModel subscriber;
  const _SelectCourseToDeleteStudentBottomSheet({required this.subscriber});

  @override
  State<_SelectCourseToDeleteStudentBottomSheet> createState() =>
      _SelectCourseToDeleteStudentBottomSheetState();
}

class _SelectCourseToDeleteStudentBottomSheetState extends State<_SelectCourseToDeleteStudentBottomSheet> {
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
              ...context.read<CourseStudentDetailsCubit>().allCourseForStudentList.map((course) => Padding(
                padding: EdgeInsets.only(bottom: edge * 0.4),
                child: PressScale(
                  onTap: () {
                    context.pop();
                    showConfirmDeleteStudentFromCourseBottomSheet(context, course: course, subscriber: widget.subscriber);
                  },
                  child: Container(
                    padding: EdgeInsets.all(edge * 0.8),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(Assets.svgsDeleteIcon),
                            SizedBox(width: edge * 0.5),
                            SubTitleText(
                              text: "remove_student_from_course".tr(),
                              fontSize: 16,
                              color: mainRedColor,
                            ),
                          ],
                        ),
                        SizedBox(height: edge * 0.2),
                        SubTitleText(text: course.name ?? "", fontSize: 13, color: blue600),
                      ],
                    ),
                  ),
                ),
              )),
              SizedBox(height: edge * 0.6),
            ],
          ),
        ),
      ),
    );
  }
}
