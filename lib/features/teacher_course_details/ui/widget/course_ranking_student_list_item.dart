import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../../core/constants/app_enums.dart';
import '../../data/model/course_ranking_model.dart';

class CourseRankingStudentListItem extends StatelessWidget {
  final CourseRankingStudent student;

  const CourseRankingStudentListItem({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge * 0.8),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Row(
        children: [
          TitleText(
            text: "#${student.rank ?? ''}",
            color: mainBlueColor,
            fontSize: 18,
          ),
          SizedBox(width: edge * 0.3),
          Material(
            shape: const CircleBorder(),
            color: mainBlueColor,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: ClipOval(
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Skeleton.replace(
                    replacement: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue100,
                      ),
                    ),
                    child: profileImageWidget(
                      student.profileImage ?? "",
                      isMale: student.gender != GenderTypeEnum.female.name && student.gender != 'female',
                      isTeacher: false,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: edge * 0.55),
          TitleText(
            text: student.name ?? '',
            color: mainBlueColor,
            fontSize: 16,
          ),
          const Spacer(),
          Row(
            children: [
              SvgPicture.asset(Assets.svgsTodo),
              SizedBox(width: edge * 0.25),
              TitleText(
                text: "${student.score ?? 0}",
                color: blue700,
                fontSize: 14,
              ),
              SubTitleText(
                text: "total_degree".tr(args: ["${student.totalScore ?? 0}"]),
                fontSize: 14,
                color: blue400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}