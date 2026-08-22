import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/models/subscribers_model.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/press_scale.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/helpers/extensions.dart';
import '../../logic/course_students/course_students_cubit.dart';
import '../../logic/course_students/course_students_state.dart';
import 'add_student_to_course_sheet.dart';
import 'student_profile_card_for_teacher.dart';

class StudentsTab extends StatelessWidget {
  const StudentsTab({super.key, required this.course});
  final TeacherCoursesModel course;
  @override
  Widget build(BuildContext context) {
    // An ended course is read-only — no new students may be invited.
    final canAddStudents = !course.isEnded;

    return BlocBuilder<CourseStudentsCubit, CourseStudentsState>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () {
            final dummySubscribers = List.generate(
              5,
              (index) => SubscriberModel(
                fullName: 'Skeleton Name Loading',
                gender: 'male',
                subscriberPoints: 100,
              ),
            );
            return Skeletonizer(
              enabled: true,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: edge, right: edge, top: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleText(
                          text: "subscribed_students".tr(args: ["5"]),
                          color: mainBlueColor,
                          fontSize: 16,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      // Independent (non-primary) + always-scrollable so pulling
                      // down reaches the outer RefreshIndicator even with a short
                      // list, matching the other tabs' pull-to-refresh.
                      primary: false,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(edge, edge * 0.8, edge, edge),
                      itemCount: dummySubscribers.length,
                      separatorBuilder: (_, index) => SizedBox(height: edge * 0.5),
                      itemBuilder: (_, index) {
                        return StudentProfileCardForTeacher(subscriber: dummySubscribers[index], course: course);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
          // displayMessage, never the model itself: printing the object put a
          // literal "Instance of 'ApiErrorModel'" on the screen. It also keeps
          // raw codes like Course.NotOwner — which this endpoint answers with
          // for a moderator who does not own the course — out of the UI.
          error: (error) => Padding(
            padding: EdgeInsets.all(edge),
            child: Center(
              child: SubTitleText(
                text: error.displayMessage,
                color: blue600,
              ),
            ),
          ),
          success: (data) {
            final subscribers = data.students?.map((s) => s.toSubscriberModel()).toList();

            return (subscribers?.isEmpty ?? true)
                ? EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: "no_students_added".tr(),
                    subtitle: "add_students_hint".tr(),
                    backToHome: false,
                    haveButton: false,
                    customButtonLabel: canAddStudents ? "add_student_".tr() : null,
                    onCustomButtonTap: canAddStudents ? () => addStudent(context) : null,
                  )
                : Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: edge, right: edge, top: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TitleText(
                              text: "subscribed_students".tr(args: ["${subscribers?.length ?? 0}"]),
                              color: mainBlueColor,
                              fontSize: 16,
                            ),
                            if (canAddStudents)
                              // Kept identical to the assignments and quizzes
                              // tabs' add buttons — the three sit on tabs of the
                              // same screen, so any drift in icon size, spacing
                              // or colour reads as a layout bug.
                              PressScale(
                                onTap: () => addStudent(context),
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.3),
                                  decoration: BoxDecoration(color: secBlueColor, borderRadius: BorderRadius.circular(radiusInput)),
                                  child: Row(
                                    children: [
                                      TitleText(text: "add".tr(), color: mainBlueColor, fontSize: 14),
                                      SizedBox(width: edge * 0.25),
                                      Icon(Icons.add, color: mainBlueColor, size: 20, fontWeight: .bold),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          // See loading branch: kept non-primary + always
                          // scrollable so the outer RefreshIndicator fires.
                          primary: false,
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(edge, edge * 0.8, edge, edge),
                          itemCount: subscribers?.length ?? 0,
                          separatorBuilder: (_, index) => SizedBox(height: edge * 0.5),
                          itemBuilder: (_, index) {
                            return StudentProfileCardForTeacher(subscriber: subscribers![index], course: course);
                          },
                        ),
                      ),
                    ],
                  );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
  void addStudent(BuildContext con){
    showModalBottomSheet(
      context: con,
      isScrollControlled: true,
      isDismissible: false,
      builder: (context) => AddStudentToCourseSheet(courseId: course.id!),
    ).then((result) {
      if (!con.mounted) return;
      if (result == true) {
        con.showSuccessToast("invite_sent_successfully".tr());
      }
    });
  }
}
