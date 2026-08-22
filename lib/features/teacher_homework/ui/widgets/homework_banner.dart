import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/pdf_attachment_card.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/model/homework_model.dart';
import 'view_homework_bottomsheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class HomeworkBanner extends StatelessWidget {
  final HomeworkItemModel detail;
  final bool isStudent;

  const HomeworkBanner({super.key, required this.detail, this.isStudent = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: edge * 0.5, horizontal: edge),
      child: Column(
        //crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(edge * 0.6),
            decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
            child: Row(
              children: [
                PressScale(
                  onTap: () {
                    showViewHomeworkBottomSheet(context, detail, isStudent: isStudent);
                  },
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(radiusInput),
                        // A PDF has no image to preview, and running it through
                        // SafeImageWidget just lands on the generic homework
                        // asset — which reads as the wrong file. Show the
                        // document icon on a plain tile instead.
                        child: isPdfAttachment(detail.attachmentUrl)
                            ? Container(
                                width: 75,
                                height: 75,
                                color: blue100,
                                child: Center(
                                  child: SvgPicture.asset(Assets.svgsPdfItem, width: 34, height: 34),
                                ),
                              )
                            : SafeImageWidget(
                                imageUrl: detail.attachmentUrl ?? '',
                                width: 75,
                                height: 75,
                                fit: BoxFit.cover,
                                fallbackWidget: Image.asset(
                                  Assets.imagesHomework,
                                  width: 75,
                                  height: 75,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.center,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: mainBlueColor.withValues(alpha: 0.5),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                Assets.svgsEye,
                                colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: edge * 0.4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitleText(text: detail.name ?? '', fontSize: 14, color: blue700),
                      SizedBox(height: edge * 0.2),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(edge * 0.35),
                            margin: EdgeInsets.zero,
                            decoration: BoxDecoration(
                              color: mainGreenColor,
                              borderRadius: BorderRadius.circular(keyboardRadius),
                            ),
                            child: SvgPicture.asset(
                              Assets.svgsCheck,
                              colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
                              width: 9,
                              height: 9,
                            ),
                          ),
                          Expanded(
                            child: LinearProgressIndicator(
                              color: mainGreenColor,
                              backgroundColor: blue200,
                              value: detail.progress,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(edge * 0.35),
                            decoration: BoxDecoration(color: blue200, shape: BoxShape.circle),
                            child: SvgPicture.asset(
                              Assets.svgsProgressEnd,
                              colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                              width: 13,
                              height: 13,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: edge * 0.2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SubTitleText(
                            text: isStudent
                                ? (detail.startDate != null
                                      ? DateFormat('dd MMMM yyyy', Intl.getCurrentLocale()).format(detail.startDate!)
                                      : '')
                                : "remaining_days".tr(args: ["${detail.remainingDays}"]),
                            fontSize: 12,
                            color: blue400,
                          ),
                          SubTitleText(
                            text: detail.endDate != null
                                ? DateFormat('dd MMMM yyyy', Intl.getCurrentLocale()).format(detail.endDate!)
                                : '',
                            fontSize: 12,
                            color: blue400,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: width - edge * 1.4,
            height: edge * 0.3,
            decoration: BoxDecoration(
              color: blue200,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(radius),
                bottomRight: Radius.circular(radius),
              ),
            ),
          ),
          SizedBox(height: edge * 0.75),
          if (!isStudent)
            Row(
              children: [
                TitleText(
                  text: "subscribed_students".tr(args: ["${detail.totalStudents ?? 0}"]),
                  color: blue800,
                  fontSize: 18,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
