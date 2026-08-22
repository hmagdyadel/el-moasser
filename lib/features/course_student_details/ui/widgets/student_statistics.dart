import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/models/subscribers_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../data/models/student_interaction_model.dart';
import '../../logic/course_student_details_cubit.dart';
import '../../logic/course_student_details_states.dart';
import 'student_details_interaction_item.dart';
import 'student_details_notification_actions.dart';
import 'student_weekly_stats_chart.dart';

class StudentStatistics extends StatelessWidget {
  const StudentStatistics({super.key, required this.course, required this.subscriber});
  final TeacherCoursesModel course;
  final SubscriberModel subscriber;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CourseStudentDetailsCubit>();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          if (cubit.allCourseForStudentList.length <= 1)
            ...[SubTitleText(text: course.name ?? ""), SizedBox(height: edge)],
          StudentWeeklyStatsChart(courseId: course.id!, studentId: subscriber.id!),
          SizedBox(height: edge),
          StudentDetailsNotificationActions(subscriber: subscriber, courseId: course.id!),
          SizedBox(height: edge),
          TitleText(text: "student_recent_interactions".tr(), fontSize: 18, color: blue800),
          SizedBox(height: edge * 0.6),
          BlocBuilder<CourseStudentDetailsCubit, CourseStudentDetailsStates>(
            builder: (context, state) {
              final isLoading = state is LoadingCourseStudentDetails;

              if (isLoading && cubit.studentInteraction.isEmpty) {
                return Skeletonizer(
                  enabled: true,
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    separatorBuilder: (_, _) => SizedBox(height: edge * 0.4),
                    itemBuilder: (_, i) => StudentDetailsInteractionItem(
                      model: StudentInteractionModel(
                        homeworkName: "Loading data...",
                        interactedAt: DateTime.now(),
                        type: StudentInteractionType.solved,
                      ),
                    ),
                  ),
                );
              }

              return cubit.studentInteraction.isEmpty
                  ? Column(
                      children: [
                        SizedBox(height: edge * 2),
                        EmptyWidget(iconUrl: Assets.svgsEmptySubjects, title: "no_interactions_yet".tr(), subtitle: "no_interactions_hint".tr(), haveButton: false),
                      ],
                    )
                  : Skeletonizer(
                      enabled: isLoading,
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: cubit.studentInteraction.length,
                        separatorBuilder: (_, _) => SizedBox(height: edge * 0.4),
                        itemBuilder: (_, i) => StudentDetailsInteractionItem(model: cubit.studentInteraction[i]),
                      ),
                    );
            },
          ),

          // BlocBuilder<CourseStudentDetailsCubit, CourseStudentDetailsStates>(
          //   builder: (context, state) {
          //     final isLoading = state.maybeWhen(
          //       initial: () => true,
          //       loading: () => true,
          //       orElse: () => false,
          //     );
          //
          //     final isEmpty = state.maybeWhen(
          //       empty: () => true,
          //       error: (_) => true,
          //       orElse: () => false,
          //     );
          //
          //     if (isEmpty) {
          //       return Column(
          //         children:[
          //           SizedBox(height: edge * 2),
          //           EmptyWidget(
          //             iconUrl: Assets.svgsEmptySubjects,
          //             title: "no_interactions_yet".tr(),
          //             subtitle: "no_interactions_hint".tr(),
          //             haveButton: false,
          //           )
          //         ] ,
          //       );
          //     }
          //
          //     final interactions = state.maybeWhen(
          //       success: (data) => data,
          //       orElse: () => List.generate(
          //         5,
          //             (index) => StudentInteractionModel(
          //           homeworkName: "Loading...",
          //           interactedAt: DateTime.now(),
          //           type: StudentInteractionType.solved,
          //         ),
          //       ),
          //     );
          //
          //     return Skeletonizer(
          //       enabled: isLoading,
          //       child: ListView.separated(
          //         shrinkWrap: true,
          //         physics: const NeverScrollableScrollPhysics(),
          //         itemCount: interactions.length,
          //         separatorBuilder: (_, _) => SizedBox(height: edge * 0.4),
          //         itemBuilder: (_, i) => StudentDetailsInteractionItem(model: interactions[i]),
          //       ),
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
