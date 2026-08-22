import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../teacher_channel/logic/channel_cubit.dart';
import '../../../teacher_channel/ui/channel_tab.dart';
import '../../data/models/student_course_model.dart';

class StudentPostsTab extends StatelessWidget {
  final StudentCourseModel course;

  const StudentPostsTab({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final postsCount = context.watch<ChannelCubit>().totalCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (course.channel != null)
          Padding(
            padding: EdgeInsets.only(left: edge, right: edge, top: edge),
            child: TitleText(
              text: "${"posts".tr()} ($postsCount)",
              fontSize: 16,
              color: blue800,
            ),
          ),
        Expanded(
          child: course.channel != null
              ? ChannelTab(
                  totalCourseCount: course.studentCount ?? 0,
                  channel: course.channel!,
                  isStudent: true,
                )
              : EmptyWidget(
                  iconUrl: Assets.svgsEmptySubjects,
                  title: "no_posts_yet".tr(),
                  subtitle: "no_posts_yet_hint".tr(),
                ),
        ),
      ],
    );
  }
}
