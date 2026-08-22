import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/model/homework_model.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/routing/route_arguments.dart';
import '../../../../core/helpers/extensions.dart';
import '../../logic/homework_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'edit_homework_bottomsheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Future<String?> showHomeworkActionsBottomSheet(
  BuildContext context, {
  required HomeworkItemModel homeworkDetails,
}) {
  final cubit = context.read<HomeworkCubit>();
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _HomeworkActionsBottomSheet(homeworkDetails: homeworkDetails),
    ),
  );
}

class _HomeworkActionsBottomSheet extends StatefulWidget {
  final HomeworkItemModel homeworkDetails;

  const _HomeworkActionsBottomSheet({required this.homeworkDetails});

  @override
  State<_HomeworkActionsBottomSheet> createState() =>
      _HomeworkActionsBottomSheetState();
}

class _HomeworkActionsBottomSheetState
    extends State<_HomeworkActionsBottomSheet> {
  bool _loadingEdit = false;
  bool _loadingResend = false;

  @override
  Widget build(BuildContext context) {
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
              if (widget.homeworkDetails.isArchived == true) ...[
                _actionTile(
                  icon: Assets.svgsRestoreCourse,
                  label: "restore_from_archive".tr(),
                  onTap: () {
                    context.pop("restore");
                  },
                ),
                SizedBox(height: edge * 0.4),
                _actionTile(
                  icon: Assets.svgsDeleteIcon,
                  label: "delete_assignment".tr(),
                  iconColor: mainRedColor,
                  onTap: () {
                    context.pop("delete");
                  },
                ),
              ] else ...[
                _actionTile(
                  icon: Assets.svgsPin,
                  label: "edit_assignment_data".tr(),
                  loading: _loadingEdit,
                  onTap: _onEditTapped,
                ),
                if (widget.homeworkDetails.status == HomeworkStatus.sent &&
                    widget.homeworkDetails.hasStarted) ...[
                  SizedBox(height: edge * 0.4),
                  _actionTile(
                    icon: Assets.svgsResendHomework,
                    label: "resend".tr(),
                    loading: _loadingResend,
                    onTap: _onResendTapped,
                  ),
                ],
                SizedBox(height: edge * 0.4),
                _actionTile(
                  icon: Assets.svgsArchive,
                  label: "add_to_archive".tr(),
                  onTap: () {
                    context.pop("archive");
                  },
                ),
              ],
              SizedBox(height: edge * 1.2),
            ],
          ),
        ),
      ),
    );
  }

  /// Opens the edit flow. Resolves the assignment's real courses first so the
  /// "current course vs all courses" choice is offered whenever the assignment
  /// spans more than one course — even when this sheet was opened from a
  /// single-course list (where [homeworkList] only holds the current course).
  /// The distinct courses an assignment was sent to, read from the in-memory
  /// list.
  ///
  /// The assignments endpoint returns one row per course-assignment, so a
  /// homework sent to the same course more than once — every resend adds
  /// another — appears once per distribution. Mapping those straight to chips
  /// listed the same course as many times as it had been resent. Keyed on the
  /// course id, matching HomeworkCubit.getAssignmentCourses, which already
  /// deduplicates the same way for the API path.
  List<TeacherCoursesModel> _coursesOfAssignment(String? assignmentId) {
    final seen = <String>{};
    final courses = <TeacherCoursesModel>[];
    for (final homework in context.read<HomeworkCubit>().homeworkList) {
      if (homework.assignmentId != assignmentId) continue;
      if (homework.courseId == null || homework.courseName == null) continue;
      if (!seen.add(homework.courseId!)) continue;
      courses.add(
        TeacherCoursesModel(id: homework.courseId, name: homework.courseName!),
      );
    }
    return courses;
  }

  Future<void> _onEditTapped() async {
    if (_loadingEdit) return;

    final cubit = context.read<HomeworkCubit>();
    final assignmentId = widget.homeworkDetails.assignmentId;

    // In-memory courses: complete only when opened from the unscoped list.
    var relatedCourses = _coursesOfAssignment(assignmentId);

    // Scoped list only knows the current course — query the unscoped list to
    // discover any sibling courses of the same assignment.
    if (relatedCourses.length <= 1 && assignmentId != null) {
      setState(() => _loadingEdit = true);
      final fetched = await cubit.getAssignmentCourses(assignmentId);
      if (!mounted) return;
      setState(() => _loadingEdit = false);
      if (fetched.length > relatedCourses.length) relatedCourses = fetched;
    }

    if (!mounted) return;
    context.pop();

    // Refresh the list after an edit so re-opening the item shows the saved
    // values (e.g. a changed number of days) instead of the stale cached ones.
    // The edit screen runs on its own cubit instance, so it can't update this
    // list — [cubit] is the still-alive list cubit captured above.
    void refreshList() => cubit.getHomeworkList(courseId: cubit.lastFetchedCourseId);

    if (relatedCourses.length > 1) {
      showEditHomeworkBottomSheet(
        context,
        homeworkDetails: widget.homeworkDetails,
        initialCourses: relatedCourses,
        onEdited: refreshList,
      );
    } else {
      final result = await context.pushNamed(
        Routes.editHomework,
        arguments: EditHomeworkArgs(
          homeworkDetails: widget.homeworkDetails,
          editAllCourses: false,
          initialCourses: relatedCourses,
        ),
      );
      if (result == true) refreshList();
    }
  }

  /// Opens the resend flow. Like the edit screen, the resend screen runs on its
  /// own cubit instance, so a successful resend can't reach this list — refresh
  /// [cubit] (the still-alive list cubit) once the screen reports success.
  Future<void> _onResendTapped() async {
    if (_loadingResend) return;

    final cubit = context.read<HomeworkCubit>();
    final assignmentId = widget.homeworkDetails.assignmentId;

    var relatedCourses = _coursesOfAssignment(assignmentId);

    // homeworkList is empty when this sheet is opened from the details screen,
    // which builds its own HomeworkCubit and never loads a list. That left the
    // resend screen with no target courses preselected, and its Send button
    // bailed out on the empty selection — the "nothing happens" report. Resolve
    // them from the API instead, exactly as _onEditTapped does.
    if (relatedCourses.isEmpty && assignmentId != null) {
      setState(() => _loadingResend = true);
      final fetched = await cubit.getAssignmentCourses(assignmentId);
      if (!mounted) return;
      setState(() => _loadingResend = false);
      relatedCourses = fetched;
    }

    if (!mounted) return;
    context.pop();

    final result = await context.pushNamed(
      Routes.resendHomework,
      arguments: ResendHomeworkArgs(
        homeworkDetails: widget.homeworkDetails,
        initialCourses: relatedCourses,
      ),
    );

    if (result == true) {
      cubit.getHomeworkList(courseId: cubit.lastFetchedCourseId);
    }
  }

  Widget _actionTile({
    required String icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = blue800,
    bool loading = false,
  }) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radiusInput),
          color: blue50,
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            ),
            SizedBox(width: edge * 0.5),
            SubTitleText(text: label, fontSize: 16, color: blue800),
            if (loading) ...[
              const Spacer(),
              Loader(color: mainBlueColor,),
            ],
          ],
        ),
      ),
    );
  }
}
