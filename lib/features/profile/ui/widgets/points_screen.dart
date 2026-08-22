import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../../generated/assets.dart';

class PointsScreen extends StatelessWidget {
  const PointsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainBlueColor,
      body: Column(
        children: [
          // Top image section
          Container(
            width: width.w,
            height: 250.h,
            decoration: const BoxDecoration(
              image: DecorationImage(image: AssetImage(Assets.imagesLoginBackground), fit: BoxFit.cover),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: edge * 2.5, horizontal: edge),
                      child: XButton(
                        onTap: () {
                          context.pop();
                        },
                        backgroundColor: whiteColor.withValues(alpha: 0.3),
                        iconColor: whiteColor,
                      ),
                    ),
                  ],
                ),

                TitleText(text: "the_points".tr(), fontSize: 30, color: whiteColor),
              ],
            ),
          ),
          Builder(
            builder: (context) {

              final svgSize = 0.5.sw; // half screen width, height = width (square)
              final points = UserUtilities().userDataForActiveAccount?.points ?? 0;

              return Center(
                child: SizedBox(
                  width: svgSize,
                  height: svgSize + edge * 2,
                  // same percentage as width → square
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      // Main asset fills the box and scales with screen/tablet
                      SvgPicture.asset(
                        Assets.svgsPointsContainer,
                        width: svgSize,
                        height: svgSize,
                        fit: BoxFit.contain,
                      ),

                      Positioned.fill(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(height: edge * 2.5),
                            Text(
                              points.toString(),
                              style: TextStyle(
                                fontSize: svgSize * 0.25,
                                color: mainOrangeColor,
                                fontWeight: FontWeight.w700,
                                fontFamily: fontName,
                              ),
                            ),
                            SubTitleText(text: "point".tr(), fontSize: 16, color: mainOrangeColor),
                          ],
                        ),
                      ),

                      // Corner decoration — bottom left for EN, bottom right for AR
                      // Positioned(
                      //   bottom: 30,
                      //   left: isArabic ? 15 : null,
                      //   right: isArabic ? null : 15,
                      //   child: SvgPicture.asset(
                      //     Assets.svgsDailyEntry,
                      //     width: svgSize * 0.4,
                      //     height: svgSize * 0.4,
                      //   ),
                      // ),
                    ],
                  ),
                ),
              );
            },
          ),
          // Middle section - Centered Row
          SizedBox(height: edge * 2.5),
          // Bottom text section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TitleText(text: "streaks_title".tr(), fontSize: 20, color: whiteColor),
                    SizedBox(width: edge * 0.2),
                    SvgPicture.asset(Assets.svgsDailyEntry, width: 28, height: 28),
                  ],
                ),
                SizedBox(height: edge * 1.5),
                SubTitleText(text: "points_screen".tr(), color: whiteColor),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: edge * 1.3, vertical: edge * 2.5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GoButton(
              fun: () {
                context.pop();
              },
              titleKey: "fantastic".tr(),
              btColor: whiteColor,
              textColor: mainBlueColor,
            ),
          ],
        ),
      ),
    );
  }
}
