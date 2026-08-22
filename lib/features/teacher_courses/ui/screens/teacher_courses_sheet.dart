import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/custom_check_box.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:el_moasser_app/features/teacher_channel/logic/channel_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/models/subscribers_model.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../../generated/assets.dart';
import '../../../subjects/data/model/subject_list_response.dart';
import '../../../teacher_channel/logic/channel_cubit.dart';
import '../../data/models/teacher_courses.dart';
import '../../logic/teacher_courses_main_cubit.dart';
import '../../logic/teacher_courses_main_state.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherCoursesSheets extends StatefulWidget {
  const TeacherCoursesSheets({super.key, required this.lo});
  final LearningObjectModel lo;
  @override
  State<TeacherCoursesSheets> createState() => _TeacherCoursesSheetsState();
}

class _TeacherCoursesSheetsState extends State<TeacherCoursesSheets> {
  late final cubit = context.read<TeacherCoursesMainCubit>();

  @override
  void initState() {
    super.initState();
    cubit.getTeacherCourses();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(topLeft: Radius.circular(radius * 1.5), topRight: Radius.circular(radius * 1.5)),
      child: Container(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * .7, minHeight: MediaQuery.of(context).size.height * .45),
        color: whiteColor,
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            SizedBox(height: edge * 1.5),

            XButton(onTap: () => context.pop()),

            SizedBox(height: edge),

            TitleText(text: "share_to_courses".tr(), color: mainBlueColor, fontSize: 18),

            SizedBox(height: edge * .4),

            SubTitleText(text: "select_courses_to_share_to".tr(), color: blue900, fontSize: 16),

            SizedBox(height: edge),

            /// List Area
            Expanded(
              child: BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const SizedBox(),

                    loading: () => _buildCourseList(),

                    empty: () => EmptyWidget(
                      iconUrl: Assets.svgsEmptySubjects,
                      title: "no_courses_for_me".tr(),
                      subtitle: "create_course_hint".tr(),
                      onCustomButtonTap: () async {
                        final result = await context.pushNamed(Routes.addCourse);

                        if (result == true) {
                          if (context.mounted) {
                            context.showSuccessToast("course_created_successfully".tr());

                            cubit.getTeacherCourses();
                          }
                        }
                      },
                      customButtonLabel: "create_course".tr(),
                      customButtonColor: mainBlueColor.withValues(alpha: .15),
                    ),

                    error: (message) => Center(child: SubTitleText(text: message)),

                    success: (_) => _buildCourseList(),
                  );
                },
              ),
            ),

            /// Fixed Bottom Button
            ///
            Padding(
              padding: EdgeInsets.only(top: edge, bottom: MediaQuery.of(context).padding.bottom + edge),
              child: BlocConsumer<ChannelCubit, ChannelStates>(
                builder: (context, state) {
                  return GoButton(
                    fun: () {
                      final list = context.read<TeacherCoursesMainCubit>().getSelectedCourses();
                      context.read<ChannelCubit>().sendMessage(channelId: list, loId: widget.lo.id!);
                    },
                    titleKey: "share".tr(),
                    loading: state is LoadingSendingMessage,
                  );
                },
                listener: (context, state){
                  state.whenOrNull(
                    success: (message){
                      context.pop();
                      context.showSuccessToast("learning_object_sent_successfully".tr());

                    },
                    error: (error){
                      context.showErrorToast(error);

                    }
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseList() {
    var fakeData = TeacherCoursesModel(
      id: "fake_id",
      name: "Course Name",
      subject: SubjectModel(name: "name", gradeName: "grade name"),
      studentList: List.generate(3, (i) => SubscriberModel()),
    );

    final currentCourseList = cubit.state is LoadingTeacherCourse ? List.generate(6, (_) => fakeData) : cubit.currentCourseList ?? [];

    return Skeletonizer(
      enabled: cubit.state is LoadingTeacherCourse,
      child: ListView.separated(
        itemCount: currentCourseList.length,
        separatorBuilder: (_, _) => SizedBox(height: edge / 2),
        itemBuilder: (context, index) {
          final item = currentCourseList[index];

          return PressScale(
            onTap: () {
              cubit.changeCourseSelection(index);
            },
            child: Container(
              padding: EdgeInsets.all(edge * .8),
              decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
              child: Row(
                children: [
                  CustomCheckBox(isChecked: item.isSelected, onChanged: (_) => cubit.changeCourseSelection(index)),

                  const SizedBox(width: 8),

                  Expanded(
                    child: SubTitleText(text: item.name ?? "", color: blue800, fontSize: 14, align: .start),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
