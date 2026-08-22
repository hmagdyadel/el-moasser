
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../../core/constants/app_enums.dart';
import '../../data/model/course_ranking_model.dart';

class CourseRankingStudentCard extends StatelessWidget {
  final CourseRankingResponse data;

  const CourseRankingStudentCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    const double sideSize = 88;
    const double centerSize = 105;
    const double badgeSize = 24;
    final double verticalOffset = centerSize / 2;

    final gold   = data.topThree[0];
    final silver = data.topThree.length > 1 ? data.topThree[1] : null;
    final bronze = data.topThree.length > 2 ? data.topThree[2] : null;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(edge, edge, edge, edge * 1.2),
          child: SizedBox(
            height: centerSize.h + verticalOffset.h + badgeSize.h + edge,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                if (bronze != null)
                  Positioned(
                    left: 3,
                    top: verticalOffset.h,
                    child: _RankAvatar(
                      student: bronze,
                      size: sideSize,
                      badgeSize: badgeSize,
                      medalAsset: Assets.svgsSilverLeader,
                    ),
                  ),
                if (silver != null)
                  Positioned(
                    right: 3,
                    top: verticalOffset.h,
                    child: _RankAvatar(
                      student: silver,
                      size: sideSize,
                      badgeSize: badgeSize,
                      medalAsset: Assets.svgsBronzeLeader,
                    ),
                  ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: _RankAvatar(
                      student: gold,
                      size: centerSize,
                      badgeSize: badgeSize,
                      medalAsset: Assets.svgsGoldLeader,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

      ],
    );
  }
}

class _RankAvatar extends StatelessWidget {
  final CourseRankingStudent student;
  final double size;
  final double badgeSize;
  final String medalAsset;

  const _RankAvatar({
    required this.student,
    required this.size,
    required this.badgeSize,
    required this.medalAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Material(
              shape: const CircleBorder(),
              color: mainBlueColor,
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: ClipOval(
                  child: SizedBox(
                    width: size.w,
                    height: size.h,
                    child: Skeleton.replace(
                      replacement: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue50,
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
            Positioned(left: -7, top: 7, child: SvgPicture.asset(medalAsset)),
            Positioned(
              bottom: -(badgeSize / 2 + 3),
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: badgeSize.w,
                  height: badgeSize.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: mainBlueColor,
                  ),
                  alignment: Alignment.center,
                  child: TitleText(
                    text: "#${student.rank ?? ''}",
                    color: whiteColor,
                    fontSize: 10,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: badgeSize.h / 2 + 3 + edge * 0.5),
        TitleText(
          text: student.name ?? '',
          fontSize: 14,
          color: mainBlueColor,
          align: TextAlign.center,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TitleText(text: "${student.score ?? 0}", fontSize: 24, color: mainRedColor),
            TitleText(text: "/${student.totalScore ?? 0}", fontSize: 11, color: blue400),
          ],
        ),
      ],
    );
  }
}




