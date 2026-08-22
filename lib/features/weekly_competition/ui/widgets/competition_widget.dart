import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../logic/competition_cubit.dart';
import 'missions_stepper.dart';

class CompetitionWidget extends StatelessWidget {
  const CompetitionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CompetitionCubit>();
    return Expanded(
      child: Container(
        padding: .all(edge),
        width: width.w,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            SubTitleText(text: 'daily_tasks_title_hint'.tr()),
            SizedBox(height: edge / 2),
            MissionProgressWidget(),
            SizedBox(height: edge),
            TitleText(
              text: "required_tasks_count".tr(args: [cubit.currentSection?.missions?.length.toString() ?? '0']),
              fontSize: 16,
              color: mainBlueColor,
            ),
            SizedBox(height: edge / 2),
            Expanded(
              child: ListView.builder(
                itemCount: cubit.currentSection?.missions?.length ?? 0,
                padding: .zero,
                itemBuilder: (context, index) {
                  final mission = cubit.currentSection!.missions![index];
                  final bool isCompleted = mission.amountOfLoSolving == mission.currentSolvingCount;
                  return Container(
                    width: width.w,
                    margin: .symmetric(vertical: edge / 2),
                    padding: .all(edge / 1.5),
                    decoration: BoxDecoration(color: isCompleted ? secGreenColor : blue50, borderRadius: .circular(radiusInput)),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          crossAxisAlignment: .center,
                          mainAxisAlignment: .center,

                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  TitleText(text: mission.name ?? "", fontSize: 16, color: blue800, align: .start),
                                  SizedBox(height: edge / 3),
                                  SubTitleText(text: mission.description ?? "", fontSize: 16,align: .start)
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 65,
                              height: 60,
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: .topCenter,
                                    child: SvgPicture.asset(
                                      mission.prizeType == "Points"
                                          ? Assets.svgsStars
                                          : mission.prizeType == "SubjectGift"
                                          ? Assets.svgsSubjectPrize
                                          : Assets.svgsHintPrize,
                                      width: 55,
                                    ),
                                  ),
                                  Align(
                                    alignment: .bottomCenter,
                                    child: Container(
                                      width: 65,
                                      height: 25,
                                      decoration: BoxDecoration(color: isCompleted ? mainGreenColor : blue200, borderRadius: BorderRadius.circular(40)),
                                      alignment: Alignment.center,
                                      child: Row(
                                        crossAxisAlignment: .center,
                                        mainAxisAlignment: .center,
                                        children: [
                                          TitleText(
                                            text: mission.prizeType == "SubjectGift" ? "day_".tr(args: [((mission.numberOfHours ?? 0) / 24).toInt().toString()]) : mission.valuePrize.toString(),
                                            color: whiteColor,
                                            fontSize: 12,
                                          ),
                                          SizedBox(width: 2),
                                          SvgPicture.asset(isCompleted ? Assets.svgsCircleCheckGreen : Assets.svgsCircleCheck),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: edge / 2),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: LinearProgressIndicator(value: (mission.currentSolvingCount ?? 0) / (mission.amountOfLoSolving ?? 1), minHeight: 12, backgroundColor: blackColor.withValues(alpha: 0.1), valueColor: AlwaysStoppedAnimation<Color>(isCompleted ? mainGreenColor : mainBlueColor)),
                              ),
                            ),
                            SizedBox(width: edge),
                            TitleText(text: "${mission.currentSolvingCount ?? 0}/${mission.amountOfLoSolving ?? 0}", fontSize: 20, color: blue800),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
