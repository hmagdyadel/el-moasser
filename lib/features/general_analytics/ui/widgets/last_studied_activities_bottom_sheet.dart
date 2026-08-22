import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/learn_object_and_points_handle/claim_point_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/mixins/coin_animation_mixin.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../../generated/assets.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../../logic/general_analytics_cubit.dart';
import '../../logic/general_analytics_states.dart';
import 'activity_item_widget.dart';

class LastStudiedActivitiesBottomSheet extends StatefulWidget {
  const LastStudiedActivitiesBottomSheet({
    super.key,
     this.pointsContainerKey,
     this.coinAnimationMixin,
  //  this.onClaimPoints,
  });

  final GlobalKey? pointsContainerKey;
  final CoinAnimationMixin? coinAnimationMixin;
  //final void Function(int earnedPoints)? onClaimPoints;

  @override
  State<LastStudiedActivitiesBottomSheet> createState() =>
      _LastStudiedActivitiesBottomSheetState();
}

class _LastStudiedActivitiesBottomSheetState
    extends State<LastStudiedActivitiesBottomSheet> {
 late final cubit=context.read<GeneralAnalyticsCubit>();
  @override
  void initState() {
    super.initState();
    cubit.getLastActivities();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.7.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(child: _buildBody()),
              ClaimPointListener(
                  refreshFun: (){},
                  coinAnimationMixin: widget.coinAnimationMixin,
                  pointsContainerKey: widget.pointsContainerKey)
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 90.h,
      decoration: BoxDecoration(
        color: secBlueColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
      ),
      padding: EdgeInsets.all(edge),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          XButton(onTap: () => context.pop(), iconPath: Assets.svgsCloseIcon),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TitleText(
                  text: 'last_activities_title'.tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                ),
                SizedBox(height: edge * 0.2),
                Expanded(
                  child: SubTitleText(
                    text: 'last_activities_hint'.tr(),
                    color: mainBlueColor,
                    fontSize: 16,
                    align: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return BlocBuilder<GeneralAnalyticsCubit, GeneralAnalyticsStates>(
      builder: (context, state) {
        return state.whenOrNull(
              loadingLastActivities: () {
                final dummyItems = List.generate(
                  6,
                  (_) =>  LearningObjectModel(
                    name: 'dummy activity name',
                    timeAgo: '2 days ago',
                    typeIcon: null,
                    isComplete: false,
                    isBookmarked: false,
                    userDegree: 10,
                    lang: context.locale.languageCode,
                    maxDegree: 10,
                  ),
                );
                return Skeletonizer(
                  enabled: true,
                  //todo:check isRTL
                  child: _buildList(dummyItems,),
                );
              },
              emptyInputLastActivities: () => const SizedBox.shrink(),
              successLastActivities: (data) {
                final items = data as List<LearningObjectModel>;
                if (items.isEmpty) {
                  return EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: "last_activities_empty_title".tr(),
                    subtitle: "last_activities_empty_hint".tr(),
                    haveButton: false,
                  );
                }
                //todo:check isRTL
                return _buildList(items);
              },
              errorLastActivities: (message) => Center(
                child: SubTitleText(text: message, color: mainRedColor),
              ),
            ) ??
            const SizedBox.shrink();
      },
    );
  }

  Widget _buildList(List<LearningObjectModel> items,) {
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(edge, edge, edge, 0),
      itemCount: items.length,
      itemBuilder: (context, index) => ActivityItem(
        item: items[index],
       isRTL: items[index].lang=='ar',
       // pointsContainerKey: widget.pointsContainerKey,
        //onClaimPoints: widget.onClaimPoints,
      ),
    );
  }
}
