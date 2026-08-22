import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import 'subject_statistics_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SubjectStatisticsCardUi extends StatelessWidget {
  final String subjectId;

  const SubjectStatisticsCardUi({super.key, required this.subjectId});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PressScale(
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,

            builder: (context) {
              return SubjectStatisticsSheet(subjectId: subjectId);
            },
          );
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: edge * 0.5),
          height: 75.h,
          decoration: BoxDecoration(
            color: lavenderColor,

            borderRadius: BorderRadius.circular(radiusInner),
          ),
          child: Row(

            children: [
              SizedBox(
                width: 55,
                child: Transform.flip(
                  flipX: !(context.locale.languageCode == "ar"),
                  child: SvgPicture.asset(Assets.svgsSubjectStatistics,
                    fit: BoxFit.fill,
                    ),
                ),
              ),
              SizedBox(width: 8),
              TitleText(
                text: "subjects_statistics_".tr(),
                fontSize: 18,
                maxLine: 2,
                align: TextAlign.start,
                color: subjectStatisticsTextsColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
