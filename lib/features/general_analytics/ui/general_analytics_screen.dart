import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/mixins/coin_animation_mixin.dart';

import '../../home/ui/student_home/widgets/my_courses_header.dart';
import '../../lesson_contents/ui/widgets/lesson_content_app_bar.dart';
import '../data/models/general_analytics_response.dart';
import '../logic/general_analytics_cubit.dart';
import '../logic/general_analytics_states.dart';
import 'widgets/subject_statistics_card.dart';
import 'widgets/usage_action_row.dart';

class GeneralAnalyticsScreen extends StatefulWidget {
  const GeneralAnalyticsScreen({super.key});

  @override
  State<GeneralAnalyticsScreen> createState() => _GeneralAnalyticsScreenState();
}

class _GeneralAnalyticsScreenState extends State<GeneralAnalyticsScreen>
    with TickerProviderStateMixin, CoinAnimationMixin {
  final GlobalKey _pointsContainerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    context.read<GeneralAnalyticsCubit>().getGeneralStatistics(termKey: 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: lessonContentAppBar(
        context,
        "statistics".tr(),
        pointsContainerKey: _pointsContainerKey,
      ),
      body: ListView(
        children: [
          SizedBox(height: edge),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: edge),
            child: UsageActionsRow(
              pointsContainerKey: _pointsContainerKey,
              coinAnimationMixin: this,
              //  onClaimPoints: _handleClaimPoints,
            ),
          ),
          const MyCoursesHeader(hasHeader: false),
          BlocBuilder<GeneralAnalyticsCubit, GeneralAnalyticsStates>(
            builder: (context, state) {
              final cubit = context.read<GeneralAnalyticsCubit>();
              final isLoading = state is Loading;
              final subjects = isLoading
                  ? List.generate(3, (_) => const AnalyticsSubject())
                  : cubit.subjectList?.subjects ?? <AnalyticsSubject>[];

              return Skeletonizer(
                enabled: isLoading,
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: subjects.length,
                  separatorBuilder: (_, _) => SizedBox(height: edge),
                  itemBuilder: (_, index) =>
                      SubjectStatisticsCard(item: subjects[index]),
                ),
              );
            },
          ),
          SizedBox(height: edge),
        ],
      ),
    );
  }
// void _handleClaimPoints(int earnedPoints) {
//   Future.delayed(const Duration(milliseconds: 350), () {
//     if (!mounted) return;
//     triggerCoinAnimation(earnedPoints, _pointsContainerKey);
//   });
// }
}
