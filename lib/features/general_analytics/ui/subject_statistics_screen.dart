import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../subject_statistics/logic/subject_statistics_cubit.dart';
import '../../subject_statistics/logic/subject_statistics_states.dart';
import '../../subject_statistics/ui/widgets/subject_statistics_content.dart';
import '../data/models/general_analytics_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SubjectStatisticsScreen extends StatefulWidget {
  final AnalyticsSubject subjectItem;

  const SubjectStatisticsScreen({super.key, required this.subjectItem});

  @override
  State<SubjectStatisticsScreen> createState() =>
      _SubjectStatisticsScreenState();
}

class _SubjectStatisticsScreenState extends State<SubjectStatisticsScreen> {
  @override
  void initState() {
    context.read<SubjectStatisticsCubit>().getSubjectStatistics(
      widget.subjectItem.id ?? "0",
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: .start,
          children: [
            TitleText(
              text: "statistics".tr(),
              fontSize: 20,
              color: mainBlueColor,
            ),
            SubTitleText(
              text: widget.subjectItem.name??"",
              color: blue800,
              fontSize: 16,
            ),
          ],
        ),
        centerTitle: false,
        leadingWidth: 90,
        leading: PressScale(
          onTap: () {
            context.pop();
          },
          child: Container(
            width: 40.w,
            height: 40.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: blue50, shape: BoxShape.circle),
            child: Icon(
              Icons.arrow_back_ios_new_outlined,
              color: mainBlueColor,
              size: 24,
            ),
          ),
        ),
      ),
      body: BlocBuilder<SubjectStatisticsCubit, SubjectStatisticsStates>(
        builder: (context, state) {
          if (state is Error || state is Empty) {
            return EmptyWidget(
              iconUrl: Assets.svgsEmptySubjects,
              title: "no_recent_assessments".tr(),
              subtitle: "no_recent_assessments_subtitle".tr(),
              haveButton: false,
            );
          }

          return SubjectStatisticsContent(state: state, isBottomSheet: false);
        },
      ),
    );
  }
}
