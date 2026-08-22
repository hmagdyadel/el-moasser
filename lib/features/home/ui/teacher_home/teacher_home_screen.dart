import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../notifications/logic/notification_cubit.dart';
import '../../../reels/logic/reels_cubit.dart';
import '../../../reels/ui/reels_list.dart';
import '../../../slider/presentation/logic/slider_cubit.dart';
import '../../../slider/presentation/ui/public_sliders.dart';
import '../../logic/teacher_home_cubit.dart';
import '../../logic/teacher_home_states.dart';
import 'widgets/assignment_quiz_stats_row.dart';
import 'widgets/teacher_home_header.dart';
import 'widgets/teacher_home_chart.dart';
import '../../../../core/theming/widgets/loader.dart';

class TeacherHomeScreen extends StatelessWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TeacherHomeCubit>()..getTeacherHomeStatistics(),
      child: const _TeacherHomeContent(),
    );
  }
}

class _TeacherHomeContent extends StatefulWidget {
  const _TeacherHomeContent();

  @override
  State<_TeacherHomeContent> createState() => _TeacherHomeContentState();
}

class _TeacherHomeContentState extends State<_TeacherHomeContent> {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      backgroundColor: whiteColor,
      color: mainBlueColor,
      onRefresh: () async {
        final futures = <Future>[
          if (UserUtilities().isAuthenticated) context.read<NotificationCubit>().getGeneralInformation(),
          context.read<ReelsCubit>().getReels(),
          context.read<SliderCubit>().getPublicSliders(),
          context.read<TeacherHomeCubit>().getTeacherHomeStatistics(),
        ];
        await Future.wait(futures);
      },
      child: Column(
        children: [
          teacherHomeHeader(context),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  PublicSliders(),
                  SizedBox(height: edge),
                  ReelsList(),
                  SizedBox(height: edge * 0.4),
                  BlocBuilder<TeacherHomeCubit, TeacherHomeStates>(
                    builder: (context, state) {
                      final isLoading = state is TeacherHomeLoading;
                      final stats = context.read<TeacherHomeCubit>().statsModel;
                      
                      if (isLoading && stats == null) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 50.h),
                          child:  Loader(color: mainBlueColor),
                        );
                      }
                      
                      return Column(
                        children: [
                          TeacherHomeChart(weeks: stats?.weeks ?? []),
                          SizedBox(height: edge * 0.4),
                          AssignmentQuizStatsRow(
                            assignments: stats?.assignments,
                            quizzes: stats?.quizzes,
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
