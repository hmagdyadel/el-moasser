import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/mixins/coin_animation_mixin.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import 'student_study_plan_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class StudyPlanCardUi extends StatelessWidget {
  const StudyPlanCardUi({required this.subjectID,super.key,required this. pointsKey,required this.coinAnimationMixin});
  final String subjectID;
  final GlobalKey pointsKey;
  final CoinAnimationMixin coinAnimationMixin;
 // final void Function(int earnedPoints)? onClaimPoints;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PressScale(
        onTap: (){
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent, // Make background transparent

            builder: (context) {
              return StudentStudyPlanSheet(
                subjectID: subjectID,
                pointsKey: pointsKey,
              coinAnimationMixin: coinAnimationMixin,
              //  onClaimPoints: onClaimPoints,
              );
            },
          );
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: edge * 0.5),
          height: 75.h,
          decoration: BoxDecoration(
            color:blue25,
            borderRadius: BorderRadius.circular(radiusInner),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 55,
                child: Transform.flip(
                  flipX: !(context.locale.languageCode == "ar"),
                  child: SvgPicture.asset(Assets.svgsSvgStudyPlan,fit: BoxFit.fill,),
                ),
              ),

              SizedBox(width: 8),
              TitleText(
                text: "study_plan_".tr(),
                fontSize: 18,
                maxLine: 2,
                align: TextAlign.start,
                color: mainBlueColor,
              ),
              // SizedBox(width: 2),
              // CircleAvatar(
              //   backgroundColor: mainRedColor,
              //   radius: 12,
              //   child: TitleText(text: "2", fontSize: 14, color: whiteColor),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
