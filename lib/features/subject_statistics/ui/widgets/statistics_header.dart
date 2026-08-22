import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../logic/subject_statistics_cubit.dart';
import '../../logic/subject_statistics_states.dart';

/// Header section with title, description and close button
class StatisticsHeader extends StatelessWidget {
  const StatisticsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubjectStatisticsCubit, SubjectStatisticsStates>(
      builder: (context, state) {
        return Skeletonizer(
          enabled: state is Loading,
          child: Container(
            height: 100.h,
            decoration: BoxDecoration(
              color: subjectStatisticsHeaderColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(radius * 1.5),
                topRight: Radius.circular(radius * 1.5),
              ),
            ),
            padding: EdgeInsets.all(edge),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                XButton(
                  onTap: () => context.pop(),
                  backgroundColor: whiteColor.withValues(alpha: 0.5),
                  iconColor: subjectStatisticsTextsColor,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TitleText(
                        text: "subjects_statistics".tr(),
                        color: subjectStatisticsTextsColor,
                        fontSize: 16,
                      ),
                      SizedBox(height: edge * 0.2),
                      SubTitleText(
                        text: "subjects_statistics_hint".tr(),
                        color: subjectStatisticsTextsColor,
                        fontSize: 14,
                        align: TextAlign.start,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
