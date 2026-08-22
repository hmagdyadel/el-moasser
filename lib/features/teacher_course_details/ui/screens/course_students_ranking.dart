import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../../core/theming/widgets/public_tab_bar.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../generated/assets.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/helpers/extensions.dart';
import '../../data/model/course_ranking_model.dart';
import '../../logic/course_ranking_cubit.dart';
import '../../logic/course_ranking_states.dart';
import '../widget/add_student_to_course_sheet.dart';
import '../widget/course_ranking_student_card.dart';
import '../widget/course_ranking_student_list_item.dart';

class CourseStudentsRanking extends StatefulWidget {
  final String courseId;
  final bool isStudent;
  const CourseStudentsRanking({super.key, required this.courseId, this.isStudent = false});

  @override
  State<CourseStudentsRanking> createState() => _CourseStudentsRankingState();
}

class _CourseStudentsRankingState extends State<CourseStudentsRanking> {
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _fetchRanking(0);
  }

  void _fetchRanking(int index) {
    final period = index == 0 ? "week" : (index == 1 ? "month" : "course");
    context.read<CourseRankingCubit>().getCourseRanking(courseId: widget.courseId, period: period, isStudent: widget.isStudent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(
        title: "students_ranking".tr(),
        backBt: true,
        backGroundColor: whiteColor,
      ),
      body: BlocBuilder<CourseRankingCubit, CourseRankingStates>(
        builder: (context, state) {
          final cubit = context.read<CourseRankingCubit>();
          final isLoading = state is LoadingCourseRanking;

          final rankingData = _selectedTabIndex == 0
              ? cubit.weekRanking
              : (_selectedTabIndex == 1 ? cubit.monthRanking : cubit.durationRanking);

          final data = rankingData ?? CourseRankingResponse(
            students: isLoading ? List.generate(
              10,
              (index) => CourseRankingStudent(
                rank: index + 1,
                name: "Loading...",
                score: 0,
                totalScore: 0,
              ),
            ) : [],
          );

          return Skeletonizer(
            enabled: isLoading,
            child: PublicTabBar(
              tabs: ["week_".tr(), "month".tr(), "course_duration".tr()],
              initialIndex: _selectedTabIndex,
              onTabChanged: (index) {
                setState(() {
                  _selectedTabIndex = index;
                });
                _fetchRanking(index);
              },
              widgets: [
                _buildRankingList(data),
                _buildRankingList(data),
                _buildRankingList(data),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRankingList(CourseRankingResponse data) {
    if ((data.students ?? []).isEmpty) {
      return EmptyWidget(
        iconUrl: Assets.svgsEmptySubjects,
        title: widget.isStudent ? "no_students_ranking_student_title".tr() : "no_grades_yet".tr(),
        subtitle: widget.isStudent ? "no_students_ranking_student_hint".tr() : "no_grades_yet_hint".tr(),
        haveButton: false,

        //customButtonLabel: "add_student_".tr(),
        backToHome: false,
        onCustomButtonTap: widget.isStudent ? null : () {
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              isDismissible: false,
              builder: (context) => AddStudentToCourseSheet(courseId: widget.courseId)
          ).then((result) {
            if (!mounted) return;
            if (result == true) {
              context.showSuccessToast("invite_sent_successfully".tr());
            }
          });
        },
        customButtonColor: secBlueColor,
      );
    }

    return Column(
      children: [
        CourseRankingStudentCard(data: data),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(edge, edge * 0.8, edge, edge),
            itemCount: data.remainingList.length,
            separatorBuilder: (_, _) => SizedBox(height: edge * 0.4),
            itemBuilder: (_, index) => CourseRankingStudentListItem(
              student: data.remainingList[index],
            ),
          ),
        ),
      ],
    );
  }
}
