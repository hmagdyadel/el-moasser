import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/mixins/coin_animation_mixin.dart';
import '../../../core/theming/widgets/learn_object_and_points_handle/claim_point_listener.dart';
import '../../../core/theming/widgets/los_widget.dart';
import '../../subject_tree/data/models/subject_tree_response.dart';
import '../logic/lesson_contents_cubit.dart';
import '../logic/lesson_contents_states.dart';
import 'widgets/lesson_content_app_bar.dart';

class LessonContentScreen extends StatefulWidget {
  final SubjectsTreeData lesson;
  final bool isFromProgress;
  final bool isRTL;

  const LessonContentScreen({
    super.key,
    required this.lesson,
    required this.isRTL,
    this.isFromProgress = false,
  });

  @override
  State<LessonContentScreen> createState() => _LessonContentScreenState();
}

class _LessonContentScreenState extends State<LessonContentScreen>
    with TickerProviderStateMixin, CoinAnimationMixin {
  late final LessonContentsCubit lessonContentsCubit = context.read<LessonContentsCubit>();

  final GlobalKey _pointsContainerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    lessonContentsCubit.getLearningObject(widget.lesson.id!);
  }



  @override
  Widget build(BuildContext context) {

    return Directionality(
        textDirection:widget.isRTL?TextDirection.rtl:.ltr,
        child: Scaffold(
          appBar: lessonContentAppBar(
            context,
            widget.lesson.name ?? '',
            pointsContainerKey: _pointsContainerKey,

          ),
          body: Column(
            children: [
              Expanded(
                child: BlocBuilder<LessonContentsCubit, LessonContentsStates>(
                  builder: (context, state) {
                    final bool isLoading = state is Loading;
                    final int itemCount =
                    isLoading ? 6 : lessonContentsCubit.losModels.length;

                    return Skeletonizer(
                      enabled: isLoading,
                      child: Padding(
                        padding: EdgeInsets.all(edge),
                        child: RefreshIndicator(
                          onRefresh: () async {
                            lessonContentsCubit
                                .getLearningObject(widget.lesson.id!);
                          },
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: itemCount,
                            itemBuilder: (context, index) {
                              if (isLoading) {
                                return   LosWidget(
                                  //isRtl: widget.isRTL,
                                );
                              }

                              return LosWidget(
                                losModel: lessonContentsCubit.losModels[index],
                                isFromProgress: widget.isFromProgress,
                               // isRtl: widget.isRTL,
                                // pointsContainerKey: _pointsContainerKey,
                                //  onClaimPoints: _handleClaimPointsResult,
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              ClaimPointListener(
                refreshFun: (){
                  lessonContentsCubit.refreshLearningObjects();
                },
                coinAnimationMixin: this, pointsContainerKey: _pointsContainerKey,),
            ],
          ),
        )
    );
  }
}