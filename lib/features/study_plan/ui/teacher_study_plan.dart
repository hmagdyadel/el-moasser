import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/los_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/study_plan/logic/study_plan_cubit.dart';
import 'package:el_moasser_app/features/study_plan/logic/study_plan_states.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../data/study_plan_model.dart';

/// Teacher-side study plan.
///
/// Unlike the student bottom sheet ([StudentStudyPlanSheet]) — which uses a
/// month navigator + horizontal week selector — the teacher view is a single
/// flattened, scrollable list: every label (across all months/weeks) becomes an
/// index-widget-style title, with its learning objects rendered beneath it as
/// student-style [LosWidget] rows.
class TeacherStudyPlan extends StatefulWidget {
  const TeacherStudyPlan({required this.subjectID, super.key});

  final String subjectID;

  @override
  State<TeacherStudyPlan> createState() => _TeacherStudyPlanState();
}

class _TeacherStudyPlanState extends State<TeacherStudyPlan> {
  late final studyPlanCubit = context.read<StudyPlanCubit>();

  @override
  void initState() {
    super.initState();
    studyPlanCubit.getStudyPlan(subjectID: widget.subjectID);
  }

  /// Flattens Month → Week → Label into one ordered list, keeping only labels
  /// that actually contain learning objects.
  List<LabelModel> _flattenLabels() {
    final labels = <LabelModel>[];
    for (final month in studyPlanCubit.monthStudyPlanList) {
      for (final week in month.weeksList ?? const <WeekStudyModel>[]) {
        for (final label in week.labelsList ?? const <LabelModel>[]) {
          if (label.losList != null && label.losList!.isNotEmpty) {
            labels.add(label);
          }
        }
      }
    }
    return labels;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyPlanCubit, StudyPlanStates>(
      builder: (context, state) {
        final bool isLoading = state is LoadingStudyPlan;

        if (isLoading) {
          return Skeletonizer(
            enabled: true,
            child: _buildSkeleton(),
          );
        }

        final labels = _flattenLabels();

        if (labels.isEmpty) {
          return EmptyWidget(
            iconUrl: Assets.svgsEmptySubjects,
            title: "study_plan".tr(),
            subtitle: "study_plan_not_found".tr(),
            haveButton: false,
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(edge),
          itemCount: labels.length,
          itemBuilder: (context, index) {
            final label = labels[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: edge * 0.5),
                  child: TitleText(
                    text: label.labelName ?? '',
                    fontSize: 20,
                    color: blue800,
                    align: TextAlign.start,
                  ),
                ),
                ...label.losList!.map((los) => LosWidget(
                  losModel: los,
                  //todo:check isRtl
                  //isRtl: los.lang=='ar',
                )),
                SizedBox(height: edge * 0.5),
              ],
            );
          },
        );
      },
    );
  }

  /// A fixed placeholder layout so the loading shimmer has shape. Uses plain
  /// containers instead of real [LosWidget]s to avoid null-field issues.
  Widget _buildSkeleton() {
    return ListView.builder(
      padding: EdgeInsets.all(edge),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: edge * 0.5),
              child: TitleText(
                text: "label name placeholder",
                fontSize: 20,
                color: blue800,
                align: TextAlign.start,
              ),
            ),
            ...List.generate(
              2,
              (_) => Container(
                height: 60,
                margin: EdgeInsets.only(bottom: edge * 0.5),
                decoration: BoxDecoration(
                  color: blue100,
                  borderRadius: BorderRadius.circular(radiusInput),
                ),
              ),
            ),
            SizedBox(height: edge * 0.5),
          ],
        );
      },
    );
  }
}
