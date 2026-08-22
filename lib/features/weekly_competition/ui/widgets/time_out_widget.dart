import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/weekly_competition/logic/competition_cubit.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import 'time_count_down_end.dart';
class CompetitionTimeoutWidget extends StatelessWidget {
  const CompetitionTimeoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit=context.read<CompetitionCubit>();
    final nextWeekStartDate = cubit.competitionResponse?.nextWeekStartDate ?? "";
    return Container(
      padding: .all(edge),
      child: Column(
        children: [
          SizedBox(height: edge,),
          SizedBox(
            height: 230,width: width.w,

            child: Stack(
              children: [

                Align(
                  alignment: .bottomCenter,
                  child: Container(
                    width: width.w,height: 195,
                    alignment: .center,
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(10),

                    ),
                    child: Column(
                      mainAxisSize: .min,
                      children: [
                        Spacer(),
                        TitleText(text: "weekly_competition_ended".tr(),fontSize: 16,color: blue800,),
                        SizedBox(height: 8,),
                        // With points: show the "you got" line and the points
                        // badge. Without: show a "no points yet" message instead
                        // and hide the badge (there's nothing to show).
                        if ((cubit.competitionResponse?.earnedPoints ?? 0) > 0) ...[
                          SubTitleText(text: "you_got_points".tr(),fontSize: 16,color: blue800,),
                          SizedBox(height: 8,),
                          Container(
                            padding: .symmetric(horizontal: edge,vertical: edge/2),

                            decoration: BoxDecoration(
                            color: mainBlueColor,
                            borderRadius: .circular(radiusInput)
                          ),
                            child: TitleText(text: "points".tr(args: [cubit.competitionResponse?.earnedPoints?.toString()??"0"]),color: whiteColor,),),
                        ] else
                          SubTitleText(text: "no_points_yet".tr(),fontSize: 16,color: blue800,),
                        // Balances the top Spacer so the ended message (and points,
                        // when shown) stays vertically centered in the box.
                        Spacer(),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: .topCenter,
                  child: Container(
                    width: 76,height: 76,
                    alignment: .center,
                    decoration: BoxDecoration(
                      color: blue100,
                      borderRadius: BorderRadius.circular(10),

                    ),
                    child: SvgPicture.asset(Assets.svgsCub,fit: BoxFit.fill,width: 60,height: 60,),
                  ),
                ),
              ],
            ),
          ),
          // Only show the "next competition starts in" countdown when the next
          // week actually starts in the future. For a stale/expired response the
          // date is already in the past, so the timer would just freeze on a
          // misleading value — hide it instead.
          if (nextWeekStartDate.isNotEmpty && !cubit.isInPast(nextWeekStartDate)) ...[
            SizedBox(height: edge,),
            SubTitleText(text: "next_competition_starts_in".tr(),fontSize: 18,),
            SizedBox(height: edge,),
            TimeCountDownEnd(time: nextWeekStartDate,),
          ],

        ],
      ),
    );
  }
}
