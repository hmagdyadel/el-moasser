import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/learn_object_and_points_handle/claim_point_listener.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/features/study_plan/logic/study_plan_cubit.dart';
import 'package:el_moasser_app/features/study_plan/logic/study_plan_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';

import '../../../core/mixins/coin_animation_mixin.dart';
import '../../../core/theming/widgets/los_widget.dart';
import '../data/study_plan_model.dart';

class StudentStudyPlanSheet extends StatefulWidget {
  const StudentStudyPlanSheet({required this.subjectID, super.key,required this. pointsKey,required this.coinAnimationMixin});

  final String subjectID;
  final GlobalKey pointsKey;
  final CoinAnimationMixin coinAnimationMixin;

  @override
  State<StudentStudyPlanSheet> createState() => _StudentStudyPlanSheetState();
}

class _StudentStudyPlanSheetState extends State<StudentStudyPlanSheet> {
  late final studyPlanCubit = context.read<StudyPlanCubit>();

  @override
  void initState() {
    super.initState();
    studyPlanCubit.getStudyPlan(subjectID: widget.subjectID);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.8.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(topLeft: .circular(radius * 1.5), topRight: .circular(radius * 1.5)),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              Container(
                height: 85.h,
                decoration: BoxDecoration(
                  color: secBlueColor,
                  borderRadius: BorderRadius.only(topLeft: .circular(radius * 1.5), topRight: .circular(radius * 1.5)),
                ),
                padding: .all(edge),
                child: Row(
                  crossAxisAlignment: .center,
                  children: [
                    XButton(onTap: () => context.pop()),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        mainAxisAlignment: .center,
                        children: [
                          TitleText(text: "study_plan".tr(), color: mainBlueColor, fontSize: 16),
                          Expanded(
                            child: SubTitleText(text: "study_plan_hint".tr(), color: mainBlueColor, fontSize: 16, align: TextAlign.start),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: BlocBuilder<StudyPlanCubit, StudyPlanStates>(
                  builder: (context, state) {
                    final bool isLoading = state is LoadingStudyPlan;
                    final bool hasLos = studyPlanCubit.selectedWeek?.hasLos == true;
                    return Skeletonizer(
                      enabled: isLoading,
                      child: Padding(
                        padding: EdgeInsets.all(edge),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: .center,
                              children: [
                                InkWell(
                                  onTap: isLoading ? () {} : () => studyPlanCubit.goPreviousMonth(),
                                  child: CircleAvatar(
                                    backgroundColor: studyPlanCubit.isFirstMonth() ? blue50 : secBlueColor,

                                    child: Center(child: Icon(Icons.arrow_back_ios_sharp, size: 16, color: mainBlueColor)),
                                  ),
                                ),
                                Expanded(
                                  child: TitleText(
                                    text: isLoading ? "monthName" : studyPlanCubit.selectedMonth?.monthName?.getNameByContext(context) ?? "",
                                    color: mode800,
                                    fontSize: 18,
                                  ),
                                ),
                                InkWell(
                                  onTap: isLoading ? () {} : () => studyPlanCubit.goNextMonth(),
                                  child: CircleAvatar(
                                    backgroundColor: studyPlanCubit.isLastMonth() ? blue50 : secBlueColor,
                                    child: Center(child: Icon(Icons.arrow_forward_ios_sharp, size: 16, color: mainBlueColor)),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: edge * 0.75),
                            SizedBox(
                              height: 80,
                              width: width.w,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: isLoading
                                    ? 3
                                    : studyPlanCubit.monthStudyPlanList.isEmpty
                                    ? 0
                                    : studyPlanCubit.selectedMonth?.weeksList?.length ?? 0,
                                itemBuilder: (context, index) {
                                  final WeekStudyModel weekData = isLoading
                                      ? WeekStudyModel(hasLos: false, isCurrentWeek: false)
                                      : studyPlanCubit.selectedMonth!.weeksList![index];
                                  bool isCurrentWeek = weekData.isCurrentWeek!;
                                  bool isSelectedWeek = studyPlanCubit.selectedWeek == weekData;

                                  return InkWell(
                                    onTap: () {
                                      studyPlanCubit.setSelectedWeek(index);
                                    },
                                    child: Container(
                                      width: 90,
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      child: Stack(
                                        children: [
                                          Container(
                                            height: 75,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(radiusInput),
                                              border: Border.all(color: isLoading || !(isCurrentWeek) ? whiteColor : mainBlueColor),
                                              color: isSelectedWeek ? mainBlueColor : blue50,
                                            ),
                                            alignment: .center,
                                            child: Column(
                                              mainAxisAlignment: .center,
                                              children: [
                                                SubTitleText(
                                                  text: (weekData.weekName?.getNameByContext(context) ?? "data").split(" ").first,
                                                  maxLines: 2,
                                                  fontSize: 14,
                                                  color: isSelectedWeek ? whiteColor : mainBlueColor,
                                                  fontWeight: isSelectedWeek ? FontWeight.w700 : FontWeight.w400,
                                                ),
                                                SubTitleText(
                                                  text: (weekData.weekName?.getNameByContext(context) ?? "data").split(" ").last,
                                                  maxLines: 2,
                                                  fontSize: 20,
                                                  color: isSelectedWeek ? whiteColor : mainBlueColor,
                                                  fontWeight: isSelectedWeek ? FontWeight.w700 : FontWeight.w400,
                                                ),
                                              ],
                                            ),
                                          ),

                                          /// indicator
                                          if (!isLoading && weekData.hasLos == true)
                                            Align(
                                              alignment: Alignment.bottomCenter,
                                              child: CircleAvatar(
                                                radius: 7,
                                                backgroundColor: whiteColor,
                                                child: weekData.isCompleted!
                                                    ? Icon(Icons.check_circle, color: mainGreenColor, size: 14)
                                                    : CircleAvatar(radius: 5, backgroundColor: mainOrangeColor),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: edge),
                            Expanded(
                              child: (studyPlanCubit.selectedWeek?.labelsList == null || studyPlanCubit.selectedWeek!.labelsList!.isEmpty)
                                  ? EmptyWidget(
                                      iconUrl: Assets.svgsEmptySubjects,
                                      title: "study_plan".tr(),
                                      subtitle: "study_plan_not_found".tr(),
                                      haveButton: false,
                                    )
                                  : ListView.builder(
                                itemCount: studyPlanCubit.selectedWeek?.labelsList?.length ?? 0,
                                padding: .zero,
                                itemBuilder: (context, index) {
                                  final label = studyPlanCubit.selectedWeek!.labelsList![index];
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (label.labelName != null)
                                        Padding(
                                          padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: edge / 2),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.circle,
                                                // or Icons.fiber_manual_record
                                                size: 6,
                                                color: hasLos ? mainBlueColor : blue800,
                                              ),
                                              const SizedBox(width: 8),

                                              TitleText(
                                                text: label.labelName!,
                                                fontSize: 14,
                                                fontWeight: hasLos ? FontWeight.w700 : FontWeight.w400,
                                                color: hasLos ? mainBlueColor : blue800,
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (label.losList != null && hasLos)
                                        ...label.losList!.map((los) {
                                          return LosWidget(
                                            losModel: los,
                                            //todo:check isRtl
                                          //isRtl: los.lang=='ar',
                                          //  pointsContainerKey:widget.pointsKey,
                                          //  onClaimPoints: widget.onClaimPoints,
                                          );
                                        }),
                                    ],
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: edge),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              ClaimPointListener(
                  refreshFun: (){
                    // The sheet is still open behind the points animation — keep
                    // the user on the month/week they opened the LO from.
                    studyPlanCubit.getStudyPlan(subjectID: widget.subjectID, preserveSelection: true);
                  },
                  coinAnimationMixin: widget.coinAnimationMixin,
                  pointsContainerKey: widget.pointsKey)
            ],
          ),
        ),
      ),
    );
  }
}
