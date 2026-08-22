import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/teacher_exam/data/model/exams_response.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../core/theming/widgets/press_scale.dart';
import '../../../core/theming/widgets/title_text.dart';

import '../../../generated/assets.dart';
import '../../teacher_courses/data/models/teacher_courses.dart';
import '../exam_card.dart';
import '../logic/exams_list/exams_cubit.dart';
import '../logic/exams_list/exams_state.dart';

class ExamTab extends StatefulWidget {
  const ExamTab({super.key,required this.course});
  final TeacherCoursesModel course;
  @override
  State<ExamTab> createState() => _ExamTapState();
}

class _ExamTapState extends State<ExamTab> {
  late final ExamsCubit cubit = context.read<ExamsCubit>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!cubit.isLoadingMore && cubit.hasMore) {
        cubit.getAllExams(courseId: widget.course.id!, isLoadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExamsCubit, ExamsStates>(
      builder: (context, state) {
        final isLoading = state is LoadingExams;
        final exams = cubit.exams;
        // An ended course is read-only — no new quizzes may be created.
        final canAddExam = !widget.course.isEnded;

        return Skeletonizer(
          enabled: isLoading,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TitleText(
                      text: "${"course_exams".tr()} (${exams.length})",
                      color: mainBlueColor,
                      fontSize: 16,
                    ),
                    const Spacer(),
                    if (canAddExam)
                      // Kept identical to the assignments tab's add button
                      // (t_homework_list.dart) — the two sit on adjacent tabs of
                      // the same screen, so any drift in icon size, spacing or
                      // colour reads as a layout bug.
                      PressScale(
                        onTap: () async {
                          final created = await context.pushNamed(Routes.addExam, arguments: widget.course);
                          if (created == true) {
                            cubit.getAllExams(courseId: widget.course.id!);
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.3),
                          decoration: BoxDecoration(
                            color: secBlueColor,
                            borderRadius: BorderRadius.circular(radiusInput),
                          ),
                          child: Row(
                            children: [
                              TitleText(text: "add".tr(), color: mainBlueColor, fontSize: 14),
                              SizedBox(width: edge * 0.25),
                              Icon(Icons.add, color: mainBlueColor, size: 20, fontWeight: .bold),
                            ],
                          ),
                        ),
                      )
                  ],
                ),
                SizedBox(height: edge),
                Expanded(
                  child: state.maybeWhen(
                    error: (message) => Center(child: TitleText(text: message)),
                    orElse: () {
                      if (exams.isEmpty && !isLoading) {
                        return EmptyWidget(
                          iconUrl: Assets.svgsEmptySubjects,
                          title: "no_exams_added_yet".tr(),
                          subtitle: 'no_exams_added_yet_hint'.tr(),
                          haveButton: false,
                          customButtonLabel: canAddExam ? "create_exam".tr() : null,
                          onCustomButtonTap: canAddExam
                              ? () async {
                                  final created = await context.pushNamed(Routes.addExam, arguments: widget.course);
                                  if (created == true) {
                                    cubit.getAllExams(courseId: widget.course.id!);
                                  }
                                }
                              : null,
                        );
                      }
                      return ListView.separated(
                        controller: _scrollController,
                        itemBuilder: (_, index) {
                          if (isLoading) {
                            return ExamCard(
                                exam:  ExamModel(id: '', name: 'اسم الامتحان',),
                              courseName: false,
                              course: widget.course,
                            );
                          }
                          if (index >= exams.length) {
                            return Center(
                              child: Padding(
                                padding: EdgeInsets.all(edge),
                                child: CircularProgressIndicator(color: mainBlueColor),
                              ),
                            );
                          }
                          final item = exams[index];
                          return ExamCard(
                              exam: item,
                              courseName: false,
                              course: widget.course,
                          );
                        },
                        separatorBuilder: (_, index) => SizedBox(height: edge / 2),
                        itemCount: isLoading
                            ? 5
                            : exams.length + (cubit.isLoadingMore ? 1 : 0),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }



}
