import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../logic/subject_statistics_cubit.dart';
import '../../logic/subject_statistics_states.dart';
import 'overall_progress_card.dart';
import 'progress_grid.dart';
import 'recent_assessments_list.dart';

class SubjectStatisticsContent extends StatelessWidget {
  final SubjectStatisticsStates state;
  final bool? isBottomSheet;
  final bool? isChildSubject;

  const SubjectStatisticsContent({
    super.key,
    required this.state,
    this.isBottomSheet = true,
    this.isChildSubject = false,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubjectStatisticsCubit>();
    final data = cubit.subjectStatisticsModel;
    final isLoading = state is Loading;

    return Skeletonizer(
      enabled: isLoading,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isBottomSheet == true && isChildSubject != true)
              _buildSectionTitle("progress_details".tr()),
            if (isChildSubject != true) ...[
              SizedBox(height: edge * 0.4),
              OverallProgressCard(
                percentage: data?.commitmentPercentage ?? 0,
                isLoading: isLoading,
              ),
            ],
            SizedBox(height: edge * 0.4),
            ProgressGrid(data: data),
            SizedBox(height: edge),
            _buildSectionTitle("latest_assessment_scores".tr()),
            SizedBox(height: edge * 0.4),
            RecentAssessmentsList(assessments: data?.recentAssessments ?? []),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return TitleText(text: title, color: blue800, fontSize: 20);
  }
}
