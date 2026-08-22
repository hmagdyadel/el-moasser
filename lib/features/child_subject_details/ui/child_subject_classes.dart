import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/di/dependency_injection.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../course_student_details/data/models/student_interaction_model.dart';
import '../../course_student_details/ui/widgets/student_details_interaction_item.dart';
import '../logic/child_subject_class_cubit.dart';
import '../logic/child_subject_details_states.dart';
import 'widgets/child_subject_stats_chart.dart';

class ChildSubjectClasses extends StatelessWidget {
  const ChildSubjectClasses({super.key, required this.subjectId});

  final String subjectId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChildSubjectClassCubit>()..fetchSubjectData(subjectId),
      child: _ChildSubjectClassesView(subjectId: subjectId),
    );
  }
}

class _ChildSubjectClassesView extends StatelessWidget {
  const _ChildSubjectClassesView({required this.subjectId});

  final String subjectId;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge * 0.4),
            ChildSubjectStatsChart(subjectId: subjectId),
            SizedBox(height: edge),
            TitleText(text: "student_recent_interactions".tr(), fontSize: 18, color: blue800),
            SizedBox(height: edge * 0.6),
            const _RecentInteractionsList(),
          ],
        ),
      ),
    );
  }
}

class _RecentInteractionsList extends StatelessWidget {
  const _RecentInteractionsList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChildSubjectClassCubit, ChildSubjectDetailsStates>(
      builder: (context, state) {
        final cubit = context.read<ChildSubjectClassCubit>();
        final isLoading = state.maybeWhen(loading: () => true, orElse: () => false);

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
                  EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: "no_interactions_yet".tr(),
                    subtitle: "no_interactions_hint".tr(),
                    haveButton: false,
                  ),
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
    );
  }
}
