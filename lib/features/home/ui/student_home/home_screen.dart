import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/notifications/logic/notification_cubit.dart';
import 'package:el_moasser_app/features/notifications/logic/notification_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/mixins/coin_animation_mixin.dart';
import '../../../reels/logic/reels_cubit.dart';
import '../../../reels/ui/reels_list.dart';
import '../../../slider/presentation/logic/slider_cubit.dart';
import '../../../slider/presentation/ui/public_sliders.dart';
import '../../../subjects/logic/subject_cubit.dart';
import '../../../subjects/ui/widgets/subjects_grid.dart';
import 'widgets/home_header.dart';
import 'widgets/my_courses_header.dart';
import 'widgets/points_and_tasks_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin, CoinAnimationMixin {
  final GlobalKey _pointsContainerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      backgroundColor: whiteColor,
      color: mainBlueColor,
      onRefresh: () async {
        final subjectCubit = context.read<SubjectCubit>();
        final futures = <Future>[
          if (UserUtilities().isAuthenticated)
            context.read<NotificationCubit>().getGeneralInformation(),
          context.read<ReelsCubit>().getReels(),
          context.read<SliderCubit>().getPublicSliders(),
          subjectCubit.getHomeSubjectsList(termKey: subjectCubit.selectedTerm),
        ];
        await Future.wait(futures);
      },
      child: Column(
        children: [
          homeHeader(context),

          //HtmlLatexView(htmlText: '''<p>استخدم المعادلة دي <span class=\"math\">2n^2</span></p>'''),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),

              child: Column(
                crossAxisAlignment: .start,
                children: [
                // HtmlLatexView(htmlText: htmlForTest)
                 PublicSliders(),
                  SizedBox(height: edge,),
                  BlocBuilder<NotificationCubit,NotificationState>(
                      builder:(_,_){
                        return  PointsAndTasksCard(
                          pointsContainerKey: _pointsContainerKey,
                          coinAnimationMixin: this,
                          weeklyCompetitionCount: context
                              .read<NotificationCubit>()
                              .weeklyCompetitionCount,
                        );
                      }
                  ),

                  ReelsList(),
                  MyCoursesHeader(),
                  SubjectGrid(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
