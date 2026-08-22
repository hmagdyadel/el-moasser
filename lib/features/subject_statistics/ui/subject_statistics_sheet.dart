import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../generated/assets.dart';
import '../logic/subject_statistics_cubit.dart';
import '../logic/subject_statistics_states.dart';
import 'widgets/statistics_header.dart';
import 'widgets/subject_statistics_content.dart';

class SubjectStatisticsSheet extends StatefulWidget {
  final String subjectId;

  const SubjectStatisticsSheet({super.key, required this.subjectId});

  @override
  State<SubjectStatisticsSheet> createState() => _SubjectStatisticsSheetState();
}

class _SubjectStatisticsSheetState extends State<SubjectStatisticsSheet> {
  @override
  void initState() {
    context.read<SubjectStatisticsCubit>().getSubjectStatistics(widget.subjectId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.8.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              const StatisticsHeader(),
              Expanded(
                child:
                    BlocBuilder<
                      SubjectStatisticsCubit,
                      SubjectStatisticsStates
                    >(
                      builder: (context, state) {
                        if (state is Error || state is Empty) {
                          return EmptyWidget(
                            iconUrl: Assets.svgsEmptySubjects,
                            title: "no_recent_assessments".tr(),
                            subtitle: "no_recent_assessments_subtitle".tr(),
                            haveButton: false,
                          );
                        }

                        return SubjectStatisticsContent(state: state);
                      },
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
