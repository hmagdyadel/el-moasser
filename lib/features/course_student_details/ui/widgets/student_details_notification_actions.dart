import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/models/subscribers_model.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import 'send_student_parent_notification_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class StudentDetailsNotificationActions extends StatelessWidget {
  const StudentDetailsNotificationActions({super.key,required this.subscriber,required this.courseId});
  final SubscriberModel subscriber;
  final String courseId;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: PressScale(
            onTap: () => showSendStudentParentNotificationBottomSheet(
                context: context,
                userType: 'student',
                studentId: subscriber.id!,
                courseId: courseId

            ),
            child: Container(
              padding: EdgeInsets.all(edge * 0.55),
              decoration: BoxDecoration(
                color: notificationsNew,
                borderRadius: BorderRadius.circular(radiusInner),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(Assets.svgsStudentNotification,width: 40,),
                  SizedBox(width: edge * 0.5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SubTitleText(text: "send_notification".tr(), color: blue800, fontSize: 14),
                      SizedBox(height: edge * 0.1),
                      TitleText(text: "the_student".tr(), color: blue800, fontSize: 18),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: edge * 0.4),
        Expanded(
          child: PressScale(
            onTap: () {
            showSendStudentParentNotificationBottomSheet(
                context: context,
                userType: 'parents',
                studentId: subscriber.id!,
                courseId: courseId
            );

            },
            child: Container(
              padding: EdgeInsets.all(edge * 0.55),
              decoration: BoxDecoration(
                color: parentNotification,
                borderRadius: BorderRadius.circular(radiusInner),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(Assets.svgsParentNotification,width: 40,),
                  SizedBox(width: edge * 0.5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SubTitleText(text: "send_notification".tr(), color: blue800, fontSize: 14),
                      SizedBox(height: edge * 0.1),
                      TitleText(text: "the_parent".tr(), color: blue800, fontSize: 18),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
