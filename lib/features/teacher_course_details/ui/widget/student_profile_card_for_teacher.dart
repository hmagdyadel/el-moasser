import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/models/subscribers_model.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../generated/assets.dart';
import '../../../../core/constants/app_enums.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class StudentProfileCardForTeacher extends StatelessWidget {
  const StudentProfileCardForTeacher({super.key,required this.subscriber,required this.course});
  final SubscriberModel subscriber;
  final TeacherCoursesModel course;
  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: (){
        context.pushNamed(Routes.courseStudentDetailsScreen,arguments: {
          'subscriber': subscriber,
          'course': course,
        },);
      },
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
        child: Row(
          children: [
            Material(
              shape: const CircleBorder(),
              color: mainBlueColor, // BORDER COLOR
              child: Padding(
                padding: const EdgeInsets.all(2), // BORDER WIDTH
                child: ClipOval(
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: profileImageWidget(
                      subscriber.profileImage ?? "",
                      isMale: subscriber.gender != GenderTypeEnum.female.name && subscriber.gender != 'female',
                      isTeacher: false,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: edge * 0.55),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(
                    text: subscriber.fullName ?? "name",
                    color: mainBlueColor,
                    fontSize: 16,
                    maxLine: 1,
                  ),
                  SizedBox(height: edge * 0.3),
                  Row(
                    children: [
                      SvgPicture.asset(Assets.svgsTodo),
                      SizedBox(width: edge * 0.25),
                      TitleText(text: subscriber.subscriberPoints?.toString()??"0", color: blue700, fontSize: 14),
                      Flexible(
                        child: SubTitleText(
                          text: "total_degree".tr(args: [(subscriber.maxCoursePoints??0).toString()]),
                          fontSize: 14,
                          color: blue400,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: edge * 0.4),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TitleText(text: "", color: mainBlueColor, fontSize: 16),
                SizedBox(height: edge * 0.3),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(Assets.svgsInteract),
                    SizedBox(width: 2),
                    TitleText(text: "% ${subscriber.reactionRatio??0} ", color: blue700, fontSize: 14),
                    SizedBox(width: 4),
                    SubTitleText(
                      text: "engagement".tr(),
                      fontSize: 14,
                      color: blue400,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(width: edge * 0.8),
            Transform.rotate(
              angle: !(context.locale.languageCode == "ar")
                  ? 3.14
                  : 0,
              child: SvgPicture.asset(
                Assets.svgsBigArrowLeft,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
