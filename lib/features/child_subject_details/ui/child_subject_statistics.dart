import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../general_analytics/data/models/general_analytics_response.dart';
import '../../subject_statistics/logic/subject_statistics_cubit.dart';
import '../../subject_statistics/logic/subject_statistics_states.dart';
import '../../subject_statistics/ui/widgets/progress_circle_with_emoji.dart';
import '../../subject_statistics/ui/widgets/subject_statistics_content.dart';
import '../logic/child_subject_details_cubit.dart';
import '../logic/child_subject_details_states.dart' hide Error;
import 'widgets/study_plan_chart.dart';

class ChildSubjectStatistics extends StatefulWidget {
  final AnalyticsSubject subject;

  const ChildSubjectStatistics({super.key, required this.subject});

  @override
  State<ChildSubjectStatistics> createState() => _ChildSubjectStatisticsState();
}

class _ChildSubjectStatisticsState extends State<ChildSubjectStatistics> {
  @override
  void initState() {
    super.initState();
    context
        .read<ChildSubjectDetailsCubit>()
        .getProgressChart(subjectId: widget.subject.id ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: .symmetric(horizontal: edge),
            child: TitleText(
              text: "progress_in_study_plan".tr(),
              color: blue800,
              fontSize: 20,
            ),
          ),
          SizedBox(height: edge * 0.8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: edge),
            margin: EdgeInsets.symmetric(horizontal: edge),
            decoration: BoxDecoration(
              color: blue50,
              borderRadius: BorderRadius.circular(radius),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SubTitleText(
                        text: "study_elements_completion_level".tr(),
                        color: blue800,
                        fontSize: 14,
                        align: TextAlign.start,
                      ),
                    ),
                    ProgressCircleWithEmoji(
                      percentage:
                      widget.subject.commitmentPercentage?.toInt() ?? 0,
                      isLoading: false,
                    ),
                  ],
                ),
                SizedBox(height: edge * 0.8),

                BlocBuilder<ChildSubjectDetailsCubit, ChildSubjectDetailsStates>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => Center(child: Loader(color: mainBlueColor,)),
                      loading: () => Center(child: Loader(color: mainBlueColor,)),
                      loaded: () => Center(child: Loader(color: mainBlueColor,)),
                      emptyInput: () => const StudyPlanChartContainer(data: []),
                      error: (_) => const StudyPlanChartContainer(data: []),
                      success: (data) {
                        final chartData = data as List<StudyPlanChartModel>;
                        final maxVal = chartData
                            .expand((e) => [e.planValue ?? 0, e.progressValue ?? 0])
                            .fold<double>(0, (a, b) => a > b ? a : b);
                        final maxY = (maxVal * 1.3).ceilToDouble();
                        return StudyPlanChartContainer(
                          data: chartData,
                          maxY: maxY == 0 ? 10 : maxY,
                        );
                      },

                    );
                  },
                ),

                SizedBox(height: edge * 0.8),

                // ── Legend ───────────────────────────────────────────────────
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: edge * 0.6,
                    vertical: edge * 0.3,
                  ),
                  decoration: BoxDecoration(
                    color: blue100,
                    borderRadius: BorderRadius.circular(edge * 0.5),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: edge * 0.8,
                              height: edge * 0.8,
                              decoration:  BoxDecoration(
                                shape: BoxShape.circle,
                                color: mainBlueColor,
                              ),
                            ),
                            SizedBox(width: edge * 0.3),
                            SubTitleText(
                              text: "study_plan".tr(),
                              color: blue800,
                              fontSize: 14,
                              align: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: edge * 0.8,
                              height: edge * 0.8,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: mainOrangeColor,
                              ),
                            ),
                            SizedBox(width: edge * 0.3),
                            SubTitleText(
                              text: "academic_progress".tr(),
                              color: blue800,
                              fontSize: 14,
                              align: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: edge * 0.7),
              ],
            ),
          ),

          // ── Subject Statistics ───────────────────────────────────────────
          BlocBuilder<SubjectStatisticsCubit, SubjectStatisticsStates>(
            bloc: context.read<SubjectStatisticsCubit>()
              ..getSubjectStatistics(widget.subject.id ?? ''),
            builder: (context, state) {
              if (state is Error || state is Empty) {
                return EmptyWidget(
                  iconUrl: Assets.svgsEmptySubjects,
                  title: "no_recent_assessments".tr(),
                  subtitle: "no_recent_assessments_subtitle".tr(),
                  haveButton: false,
                );
              }

              return SubjectStatisticsContent(
                state: state,
                isChildSubject: true,
              );
            },
          ),
        ],
      ),
    );
  }
}