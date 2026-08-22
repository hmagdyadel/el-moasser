import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../general_analytics/data/models/general_analytics_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Compact subject card used in the 2-column grid on the child-details screen:
/// subject name, a progress ring with the subject icon and a "study plan %"
/// pill, then the class/group the child is subscribed in.
class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.subject});
  final AnalyticsSubject subject;

  @override
  Widget build(BuildContext context) {
    final accent = (subject.secondColorCode ?? subject.colorCode ?? defaultColor).hexToColor();
    final percent = (subject.commitmentPercentage ?? 0).toInt();

    return PressScale(
      onTap: () {
        context.pushNamed(Routes.childSubjectDetailsScreen, arguments: subject);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: edge * 0.6, vertical: edge * 0.8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radiusInput),
          color: (subject.colorCode ?? defaultColor).hexToColor(),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TitleText(text: subject.name ?? "", color: accent, fontSize: 16),
            SizedBox(height: edge * 0.5),
            _buildRing(accent, percent),
            SizedBox(height: edge * 0.6),
            _buildSubscribed(),
          ],
        ),
      ),
    );
  }

  Widget _buildRing(Color accent, int percent) {
    final ringSize = 92.w;
    return SizedBox(
      width: double.infinity,
      height: ringSize + 12.w,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          SizedBox(
            width: ringSize,
            height: ringSize,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: ringSize,
                  height: ringSize,
                  child: CircularProgressIndicator(
                    value: percent.clamp(0, 100) / 100,
                    strokeWidth: 8,
                    // valueColor is the completed arc, backgroundColor the
                    // remaining track — the accent belongs on the former.
                    backgroundColor: blue200,
                    valueColor: AlwaysStoppedAnimation<Color>(accent),
                  ),
                ),
                (subject.iconPath != null && subject.iconPath!.isNotEmpty)
                    ? SafeImageWidget(
                        imageUrl: subject.iconPath!,
                        width: 38.w,
                        height: 38.w,
                        fit: BoxFit.contain,
                        fallbackWidget: SvgPicture.asset(Assets.svgsBannerIcon, width: 38.w, height: 38.w),
                      )
                    : SvgPicture.asset(Assets.svgsBannerIcon, width: 38.w, height: 38.w),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.22),
              decoration: BoxDecoration(color: (subject.secondColorCode ?? defaultColor).hexToColor(), borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SubTitleText(text: "study_plan".tr(), color: whiteColor, fontSize: 10),
                  SizedBox(width: 4),
                  TitleText(text: "$percent%", color: whiteColor, fontSize: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscribed() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(Assets.svgsClassIcon, width: 18, height: 18),
        SizedBox(width: 6),
        Flexible(
          child: SubTitleText(
            text: "${"subscribed_in".tr()} ${subject.gradeName ?? ''}",
            color: (subject.secondColorCode ?? defaultColor).hexToColor(),
            fontSize: 12,
            maxLines: 2,
            textOverflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
