import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/public_tab_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/models/subscribers_model.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../../generated/assets.dart';
import '../../logic/course_student_details_cubit.dart';
import '../../logic/course_student_details_states.dart';
import '../widgets/select_course_to_delete_student_bottom_sheet.dart';
import '../widgets/student_details_info_card.dart';
import '../widgets/student_statistics.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class CourseStudentDetailsScreen extends StatefulWidget {
  const CourseStudentDetailsScreen({super.key, required this.subscriber, required this.course});
  final SubscriberModel subscriber;
  final TeacherCoursesModel course;
  @override
  State<CourseStudentDetailsScreen> createState() => _CourseStudentDetailsScreenState();
}

class _CourseStudentDetailsScreenState extends State<CourseStudentDetailsScreen> {
  late final cubit = context.read<CourseStudentDetailsCubit>();
  @override
  void initState() {
    super.initState();
    // if (widget.subscriber.id != null) {
    //   cubit.getStudentWeeklyStats(widget.course.id!, widget.subscriber.id!, 'interaction');
    // }
    cubit.getTeacherStudentsInCourse(studentId: widget.subscriber.id!,courseId: widget.course.id!,chart: "interaction");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(
        title: "student_details".tr(),
        backGroundColor: whiteColor,
        backBt: true,
        actions: [
          PressScale(
            onTap: () {
              showSelectCourseToDeleteStudentBottomSheet(context, subscriber: widget.subscriber);
            },
            child: SvgPicture.asset(Assets.svgsDottedMenu, colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn)),
          ),
          SizedBox(width: edge),
        ],
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
         Padding(
           padding:  EdgeInsets.symmetric(horizontal: edge),
           child: Column(
             crossAxisAlignment: .start,

             children: [
               StudentDetailsInfoCard(subscriber: widget.subscriber, course: widget.course),
               SizedBox(height: edge),
               TitleText(text: "enrolled_course".tr(), fontSize: 18, color: blue800),
               SizedBox(height: edge * 0.3),
             ],
           ),
         ),

          Expanded(
            child: BlocBuilder<CourseStudentDetailsCubit, CourseStudentDetailsStates>(
              builder: (context, state) {

                if (cubit.allCourseForStudentList.isEmpty) {
                  // No course list to build tabs from — either still loading, or
                  // the endpoint returned none because the teacher moderates
                  // this course rather than owning it. The cubit still fetches
                  // the course we arrived from in that case, so once loading
                  // ends there is real data to show; shimmering unconditionally
                  // left the page loading for ever.
                  final isLoading = state.maybeWhen(
                    loading: () => true,
                    initial: () => true,
                    orElse: () => false,
                  );
                  return Skeletonizer(
                    enabled: isLoading,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: StudentStatistics(course: widget.course, subscriber: widget.subscriber),
                    ),
                  );
                }

                // The cubit loaded the data for the course we arrived from, so
                // open on that tab — otherwise tab 0 renders another course's
                // interactions until the user switches tabs.
                final initialIndex = cubit.allCourseForStudentList.indexWhere(
                  (c) => c.id == widget.course.id,
                );

                return cubit.allCourseForStudentList.length == 1
                    ? Padding(padding: EdgeInsets.symmetric(horizontal: edge),child: StudentStatistics(course: cubit.allCourseForStudentList.first, subscriber: widget.subscriber),)
                    : PublicTabBar(
                        initialIndex: initialIndex < 0 ? 0 : initialIndex,
                        onTabChanged: (index) {
                          final selectedCourse = cubit.allCourseForStudentList[index];
                          cubit.fetchCourseData(
                            courseId: selectedCourse.id!,
                            studentId: widget.subscriber.id!,
                            chart: "interaction",
                          );
                        },
                        tabs: cubit.allCourseForStudentList.map((course) => course.name ?? "").toList(),
                        widgets: cubit.allCourseForStudentList.map((course) => 
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: edge),
                            child: StudentStatistics(course: course, subscriber: widget.subscriber),
                          )
                        ).toList()
                      );
              },
            ),
          ),
        ],
      ),
    );
  }
}
