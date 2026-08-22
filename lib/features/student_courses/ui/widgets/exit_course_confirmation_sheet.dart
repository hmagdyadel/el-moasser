import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/student_course_model.dart';
import '../../logic/student_courses_cubit.dart';

class ExitCourseConfirmationSheet extends StatefulWidget {
  final StudentCourseModel course;

  const ExitCourseConfirmationSheet({super.key, required this.course});

  @override
  State<ExitCourseConfirmationSheet> createState() => _ExitCourseConfirmationSheetState();
}

class _ExitCourseConfirmationSheetState extends State<ExitCourseConfirmationSheet> {
  bool isLoading = false;

  void _onExit() async {
    if (widget.course.id == null) return;
    setState(() => isLoading = true);

    final cubit = context.read<StudentCoursesCubit>();
    final success = await cubit.leaveCourse(widget.course.id!);

    if (mounted) {
      setState(() => isLoading = false);
      if (success) {
        context.pop();
        context.showSuccessToast("course_left_successfully".tr());
      }
    }
  }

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
              XButton(
                onTap: () {
                  if (!isLoading) context.pop();
                },
                iconColor: mainRedColor,
              ),
              SizedBox(height: edge),
              TitleText(text: "exit_from_course".tr(), color: mainRedColor, fontSize: 18),
              SizedBox(height: edge * 0.5),
              SubTitleText(
                text: "exit_course_confirm_subtitle".tr(args: [widget.course.name ?? '']),
                color: blue800,
                fontSize: 16,
                align: TextAlign.start,
              ),

              SizedBox(height: edge * .65),
              Row(
                children: [
                  SvgPicture.asset(
                    Assets.svgsInfo,
                    colorFilter: ColorFilter.mode(mainRedColor, BlendMode.srcIn),
                  ),
                  SizedBox(width: edge * 0.5),
                  SubTitleText(
                    text: "cannot_undo_after_execution".tr(),
                    color: mainRedColor,
                    fontSize: 14,
                    align: TextAlign.start,
                  ),
                ],
              ),
              SizedBox(height: edge * 1.5),
              Row(
                children: [
                  Expanded(
                    child: GoButton(
                      fun: _onExit,
                      titleKey: "exit_button".tr(),
                      btColor: mainRedColor,
                      textColor: whiteColor,
                      loading: isLoading,
                    ),
                  ),
                  SizedBox(width: edge * 0.5),
                  Expanded(
                    child: GoButton(
                      fun: () {
                        if (!isLoading) context.pop();
                      },
                      titleKey: "cancel".tr(),
                      btColor: secBlueColor,
                      textColor: mainBlueColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: edge * 1.5),
            ],
          ),
        ),
      ),
    );
  }
}
