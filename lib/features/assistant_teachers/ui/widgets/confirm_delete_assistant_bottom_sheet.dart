import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';
import '../../data/models/course_moderator_model.dart';
import '../../logic/assistant_teachers_cubit.dart';
import '../../logic/assistant_teachers_state.dart';

void showConfirmDeleteAssistantBottomSheet(
  BuildContext context, {
  required CourseModeratorModel teacher,
  required String courseId,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: context.read<AssistantTeachersCubit>(),
      child: _ConfirmDeleteAssistantBottomSheet(teacher: teacher, courseId: courseId),
    ),
  );
}

class _ConfirmDeleteAssistantBottomSheet extends StatefulWidget {
  final CourseModeratorModel teacher;
  final String courseId;
  const _ConfirmDeleteAssistantBottomSheet({required this.teacher, required this.courseId});

  @override
  State<_ConfirmDeleteAssistantBottomSheet> createState() =>
      _ConfirmDeleteAssistantBottomSheetState();
}

class _ConfirmDeleteAssistantBottomSheetState extends State<_ConfirmDeleteAssistantBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AssistantTeachersCubit>();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: BlocConsumer<AssistantTeachersCubit, AssistantTeachersState>(
        listener: (context, state) {
          state.whenOrNull(
            deleteSuccess: (_) {
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            error: (error) {
              context.showErrorToast(error.errorMessage ?? "");
            },
          );
        },
        builder: (context, state) {
          final isLoading = state is Loading;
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
                  XButton(onTap: () => Navigator.pop(context), iconColor: mainRedColor),
                  SizedBox(height: edge * 0.4),
                  TitleText(text: "remove_assistant".tr(), color: mainRedColor, fontSize: 16),
                  SizedBox(height: edge * 0.4),
                  SubTitleText(
                    text: "remove_assistant_hint".tr(args: [widget.teacher.teacherName ?? "", cubit.courseName ?? ""]),
                    align: TextAlign.start,
                    color: blue800,
                    fontSize: 16,
                  ),
                  SizedBox(height: edge * 1.8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GoButton(
                          fun: isLoading
                              ? () {}
                              : () => cubit.deleteAssistantTeacher(
                                    courseId: widget.courseId,
                                    teacherId: widget.teacher.teacherId!,
                                  ),
                          titleKey:  "delete".tr(),
                          btColor: mainRedColor,
                          loading: isLoading,
                        ),
                      ),
                      SizedBox(width: edge * 0.4),
                      Expanded(
                        child: GoButton(
                          fun: isLoading ? () {} : () => Navigator.pop(context),
                          titleKey: "back".tr(),
                          btColor: secBlueColor,
                          textColor: mainBlueColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: edge),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
