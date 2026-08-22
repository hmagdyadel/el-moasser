import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/student_interaction_model.dart';


class StudentDetailsInteractionItem extends StatelessWidget {
  const StudentDetailsInteractionItem({super.key, required this.model});

  final StudentInteractionModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radiusInput),
        color: blue50,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(text: model.homeworkName, fontSize: 16, color: mainBlueColor),
              SizedBox(height: edge * 0.35),
              SubTitleText(
                text: switch (model.type) {
                  StudentInteractionType.unread => "not_read".tr(),
                  StudentInteractionType.read =>
                    "read_at".tr(args: [model.formattedDate, model.formattedTime]),
                  _ => "solved_at".tr(args: [model.formattedDate, model.formattedTime]),
                },
                fontSize: 14,
                color: blue600,
              ),
            ],
          ),
          const Spacer(),
          _buildTrailing(),
        ],
      ),
    );
  }

  Widget _buildTrailing() {
    switch (model.type) {
      case StudentInteractionType.unread:
        return Skeleton.replace(
          replacement: Container(
            width: 50.w,
            height: 50.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: blue50,
            ),
          ),
          child: SvgPicture.asset(Assets.svgsUnread),
        );
      case StudentInteractionType.solved:
        return Skeleton.replace(
          replacement: Container(
            width: 50.w,
            height: 50.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: blue50,
            ),
          ),
          child: SvgPicture.asset(Assets.svgsSolvedHomework),
        );
      case StudentInteractionType.read:
        return Skeleton.replace(
          replacement: Container(
            width: 50.w,
            height: 50.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: blue50,
            ),
          ),
          child: SvgPicture.asset(Assets.svgsReadedHomework),
        );
      case StudentInteractionType.quiz:
        final score = model.quizScore ?? 0;
        final double percentage = score / 100;
        return Skeleton.replace(
          replacement: Container(
            width: 50.w,
            height: 50.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: blue50,
            ),
          ),
          child: SizedBox(
            width: 50.w,
            height: 50.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: percentage,
                    strokeWidth: 6,
                    backgroundColor: whiteColor,
                    valueColor: AlwaysStoppedAnimation<Color>(_getColor(percentage)),
                  ),
                ),
                TitleText(text: "$score%", fontSize: 18, color: _getColor(percentage)),
              ],
            ),
          ),
        );
    }
  }

  Color _getColor(double percentage) {
    if (percentage > 0.9) {
      return mainGreenColor;
    } else if (percentage > 0.70) {
      return mainOrangeColor;
    } else {
      return mainRedColor;
    }
  }
}