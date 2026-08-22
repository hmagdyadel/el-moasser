import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/data_confirmation_dialog_box.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/course_moderator_model.dart';
import '../../../login/data/models/login_response.dart';
import '../../logic/assistant_teachers_cubit.dart';
import '../../logic/assistant_teachers_state.dart';
import '../widgets/add_assistant_teacher_sheet.dart';
import '../widgets/confirm_delete_assistant_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AssistantTeachersScreen extends StatefulWidget {
  final String courseId;

  const AssistantTeachersScreen({super.key, required this.courseId});

  @override
  State<AssistantTeachersScreen> createState() => _AssistantTeachersScreenState();
}

class _AssistantTeachersScreenState extends State<AssistantTeachersScreen> {
  late final cubit = context.read<AssistantTeachersCubit>();

  @override
  void initState() {
    cubit.getAssistantTeachers(widget.courseId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(backGroundColor: whiteColor, backBt: true, title: "assistant_teachers".tr()),
      body: Padding(
        padding: EdgeInsets.all(edge),
        child: BlocConsumer<AssistantTeachersCubit, AssistantTeachersState>(
          builder: (context, state) {
            final isLoading = state is Loading;
            final teachersList = isLoading
                ? List.generate(
                    3,
                    (index) => CourseModeratorModel(
                      teacherName: "Loading name",
                      courseRoleDisplayName: "Loading role",
                    ),
                  )
                : (cubit.assistantTeachers ?? []);

            if (!isLoading && teachersList.isEmpty) {
              return EmptyWidget(
                iconUrl: Assets.svgsEmptyParents,
                title: "no_assistant_teachers".tr(),
                subtitle: "start_adding_assistant_teachers".tr(),
                haveButton: false,
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleText(
                  text: "assistant_teachers_count".tr(args: [isLoading ? "0" : teachersList.length.toString()]),
                  fontSize: 18,
                  color: blue800,
                ),
                SizedBox(height: edge),
                Expanded(
                  child: Skeletonizer(
                    enabled: isLoading,
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: teachersList.length,
                      separatorBuilder: (_, _) => SizedBox(height: edge / 2),
                      itemBuilder: (_, index) {
                        var teacher = teachersList[index];
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: edge,
                            vertical: edge * 0.8,
                          ),
                          decoration: BoxDecoration(
                            color: blue50,
                            borderRadius: BorderRadius.circular(radiusInput),
                          ),
                          child: Row(
                            children: [
                              Material(
                                shape: const CircleBorder(),
                                color: mainBlueColor,
                                child: Padding(
                                  padding: const EdgeInsets.all(2),
                                  child: ClipOval(
                                    child: SizedBox(
                                      width: 44,
                                      height: 44,
                                      child: profileImageWidget(
                                        teacher.teacherProfileImage ?? "",
                                        isMale: teacher.teacherGender?.toLowerCase() != 'female',
                                        isTeacher: true,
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
                                      text: teacher.teacherName ?? "name",
                                      align: TextAlign.start,
                                      color: mainBlueColor,
                                      fontSize: 16,
                                    ),
                                    SizedBox(height: 8),
                                    SubTitleText(
                                      text: teacher.teacherPhone ?? "",
                                      align: TextAlign.start,
                                      color: blue800,
                                      fontSize: 16,
                                    ),
                                  ],
                                ),
                              ),
                              PressScale(
                                onTap: () {
                                  showConfirmDeleteAssistantBottomSheet(context, teacher: teacher, courseId: widget.courseId);
                                },
                                child: SvgPicture.asset(
                                  Assets.svgsDeleteIcon2,
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
          listener: (context, state) {
            state.whenOrNull(
              searchSuccess: (response) async {
                response as UserDataModel?;
                if (response != null) {
                  bool? add = await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: false,
                    builder: (context) => DataConfirmationDialogBox(
                      person: response,
                      isParent: false,
                      isTeacher: true,
                      isLoading: state is Loading,
                    ),
                  );
                  if (add ?? false) {
                    cubit.addAssistantTeacher(courseId: widget.courseId, targetUserId: response.id!);
                  }
                }
              },
              addSuccess: (message) {
                context.showSuccessToast(message?.toString() ?? "");
                cubit.getAssistantTeachers(widget.courseId);
              },
              deleteSuccess: (message) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (context.mounted) {
                    context.showSuccessToast(message?.toString() ?? "");
                  }
                });
                cubit.getAssistantTeachers(widget.courseId);
              },
              error: (error) {
                context.showErrorToast(error.errorMessage ?? "");
              },
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: edge,
          top: edge,
          right: edge,
          bottom: edge + MediaQuery.of(context).padding.bottom,
        ),
        child: GoButton(
          fun: () async {
            final result = await showModalBottomSheet<String>(
              context: context,
              isScrollControlled: true,
              isDismissible: true,
              backgroundColor: Colors.transparent,
              builder: (_) => Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: const AddAssistantTeacherSheet(),
              ),
            );
            if (result != null && result.isNotEmpty) {
              if (!context.mounted) return;
              cubit.searchForTeacher(searchKey: result);
            }
          },
          titleKey: "add_assistant_teacher".tr(),
          btColor: secBlueColor,
          textColor: mainBlueColor,
        ),
      ),
    );
  }
}
