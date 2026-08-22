import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../data/models/general_analytics_response.dart';
import '../../logic/general_analytics_cubit.dart';
import '../../logic/general_analytics_states.dart';
import 'subject_header.dart';
import 'subject_state_row.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SubjectStatisticsCard extends StatelessWidget {
  final AnalyticsSubject item;

  const SubjectStatisticsCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GeneralAnalyticsCubit, GeneralAnalyticsStates>(
      builder: (context, state) {
        final isLoading = state is Loading;

        return Skeletonizer(
          enabled: isLoading,
          child: PressScale(
            onTap: () => context.pushNamed(
              Routes.subjectStatisticsScreen,
              arguments: item,
            ),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: edge),
              padding: EdgeInsets.all(edge * 0.8),
              decoration: BoxDecoration(
                color: hexToColor(item.colorCode ?? defaultColor),
                borderRadius: BorderRadius.circular(radiusInput),
              ),
              child: Column(
                children: [
                  SubjectHeader(item: item),
                  SizedBox(height: edge),
                  SubjectStatsRow(item: item),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Color hexToColor(String hexColor) {
  hexColor = hexColor.replaceAll('#', '');
  if (hexColor.length == 6) {
    hexColor = 'FF$hexColor'; // Add alpha if not present
  }
  return Color(int.parse(hexColor, radix: 16));
}
