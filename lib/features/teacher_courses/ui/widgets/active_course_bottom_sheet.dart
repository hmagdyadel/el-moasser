import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/widgets/decision_dialog.dart';
import '../../data/models/teacher_courses.dart';
import '../../logic/edit_course/edit_course_cubit.dart';
import '../../logic/edit_course/edit_course_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Future<dynamic> showActiveCourseBottomSheet(
  BuildContext context,
  TeacherCoursesModel teacherCourse,
) {
  return showModalBottomSheet<dynamic>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider(
      create: (_) => getIt<EditCourseCubit>(),
      child: _ActiveCourseBottomSheet(teacherCourse: teacherCourse),
    ),
  );
}

class _ActiveCourseBottomSheet extends StatefulWidget {
  final TeacherCoursesModel teacherCourse;
  const _ActiveCourseBottomSheet({required this.teacherCourse});

  @override
  State<_ActiveCourseBottomSheet> createState() =>
      _ActiveCourseBottomSheetState();
}

class _ActiveCourseBottomSheetState extends State<_ActiveCourseBottomSheet> {
  String? _pendingAction;

  bool get _isLoading => context.read<EditCourseCubit>().state is Loading;

  void _onArchiveTapped() {
    if (_isLoading) return;
    _pendingAction = "archive";
    context.read<EditCourseCubit>().archiveCourse(
      courseId: widget.teacherCourse.id ?? '',
      isArchived: true,
    );
  }

  void _onRestoreTapped() {
    if (_isLoading) return;
    _pendingAction = "restore";
    context.read<EditCourseCubit>().archiveCourse(
      courseId: widget.teacherCourse.id ?? '',
      isArchived: false,
    );
  }

  void _onDeleteTapped() {
    if (_isLoading) return;
    showDialog(
      context: context,
      builder: (dialogCtx) => DecisionDialog(
        title: "delete_course".tr(),
        message: "delete_course_confirm".tr(),
        positiveButtonTitle: "delete".tr(),
        positiveFun: () {
          dialogCtx.pop();
          _pendingAction = "delete";
          context.read<EditCourseCubit>().deleteCourse(
            widget.teacherCourse.id ?? '',
          );
        },
        negativeButtonTitle: "cancel".tr(),
        negativeFun: () {
          dialogCtx.pop();
        },
        isLoading: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArchived = widget.teacherCourse.isArchived == true;

    return BlocConsumer<EditCourseCubit, EditCourseStates>(
      listener: (context, state) {
        state.whenOrNull(
          success: () {
            if (_pendingAction == "delete") {
              context.pop("deleted");
            } else if (_pendingAction == "archive") {
              context.pop("archived");
            } else if (_pendingAction == "restore") {
              context.pop("restored");
            }
          },
          error: (message) {
            context.showErrorToast(message);
          },
        );
      },
      builder: (context, state) {
        final bool isLoading = state is Loading;
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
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
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isArchived) ...[
                          // Assistant Teachers
                          PressScale(
                            onTap: () {
                              if (_isLoading) return;
                              context.pop();
                              context.pushNamed(
                                Routes.assistantTeachersScreen,
                                arguments: widget.teacherCourse.id,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(edge * 0.8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  radiusInput,
                                ),
                                color: blue50,
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    Assets.svgsParentHomeInactive,
                                    colorFilter: ColorFilter.mode(
                                      blue800,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: edge * 0.5),
                                  SubTitleText(
                                    text: "assistant_teachers".tr(),
                                    fontSize: 16,
                                    color: blue800,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: edge * 0.4),
                          // Edit Course
                          PressScale(
                            onTap: () async {
                              if (_isLoading) return;
                              final result = await context.pushNamed(
                                Routes.teacherEditCourseScreen,
                                arguments: widget.teacherCourse,
                              );
                              if (context.mounted && result != null) {
                                context.pop(result);
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.all(edge * 0.8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  radiusInput,
                                ),
                                color: blue50,
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    Assets.svgsPin,
                                    colorFilter: ColorFilter.mode(
                                      blue800,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: edge * 0.5),
                                  SubTitleText(
                                    text: "edit_course_data".tr(),
                                    fontSize: 16,
                                    color: blue800,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: edge * 0.4),
                          // Archive Course
                          PressScale(
                            onTap: _onArchiveTapped,
                            child: Container(
                              padding: EdgeInsets.all(edge * 0.8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  radiusInput,
                                ),
                                color: blue50,
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    Assets.svgsArchive,
                                    colorFilter: ColorFilter.mode(
                                      blue800,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: edge * 0.5),
                                  SubTitleText(
                                    text: "add_to_archive".tr(),
                                    fontSize: 16,
                                    color: blue800,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ] else ...[
                          // Restore Course
                          PressScale(
                            onTap: _onRestoreTapped,
                            child: Container(
                              padding: EdgeInsets.all(edge * 0.8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  radiusInput,
                                ),
                                color: blue50,
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    Assets.svgsRestoreCourse,
                                    colorFilter: ColorFilter.mode(
                                      blue800,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: edge * 0.5),
                                  SubTitleText(
                                    text: "restore_from_archive".tr(),
                                    fontSize: 16,
                                    color: blue800,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: edge * 0.4),
                          // Delete Course
                          PressScale(
                            onTap: _onDeleteTapped,
                            child: Container(
                              padding: EdgeInsets.all(edge * 0.8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  radiusInput,
                                ),
                                color: blue50,
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    Assets.svgsDeleteIcon,
                                    colorFilter: ColorFilter.mode(
                                      mainRedColor,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: edge * 0.5),
                                  SubTitleText(
                                    text: "delete_course".tr(),
                                    fontSize: 16,
                                    color: blue800,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        SizedBox(height: edge * 1.2),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
