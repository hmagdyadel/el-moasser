import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/constants/app_enums.dart';


import '../../../../core/models/subscribers_model.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';

class StudentDetailsInfoCard extends StatelessWidget {
  const StudentDetailsInfoCard({super.key, required this.subscriber, required this.course});
  final SubscriberModel subscriber;
  final TeacherCoursesModel course;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(text: subscriber.fullName ?? "", color: mainBlueColor, fontSize: 16),
              SizedBox(height: edge * 0.3),
              Row(
                children: [
                  SubTitleText(text: course.subject?.gradeName ?? "", color: blue600, fontSize: 14),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
