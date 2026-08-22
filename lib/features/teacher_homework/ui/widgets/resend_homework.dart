import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/inner_app_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/pdf_attachment_card.dart';
import 'package:el_moasser_app/core/theming/widgets/safe_image_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/features/subjects/logic/subject_cubit.dart';
import 'package:el_moasser_app/features/subjects/logic/subject_states.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/routing/route_arguments.dart';
import '../../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../../core/theming/widgets/bottom_sheet_multi_select_list.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/multi_select_chips_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../data/model/create_homework_request.dart';
import '../../data/model/homework_model.dart';
import '../../logic/homework_cubit.dart';
import '../../logic/homework_states.dart';
import 'send_homework_bottomsheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ResendHomework extends StatefulWidget {
  final HomeworkItemModel homeworkDetails;
  final List<TeacherCoursesModel> initialCourses;

  const ResendHomework({
    super.key,
    required this.homeworkDetails,
    required this.initialCourses,
  });

  @override
  State<ResendHomework> createState() => _ResendHomeworkState();
}

class _ResendHomeworkState extends State<ResendHomework> {
  List<TeacherCoursesModel> selectedCourses = [];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _daysController = TextEditingController();
  bool? _lastPressedIsDraft;

  SubjectModel? selectedSubject;

  @override
  void initState() {
    super.initState();
    context.read<SubjectCubit>().filterSubjects();
    context.read<HomeworkCubit>().getHomeworkCourses();

    _nameController.text = widget.homeworkDetails.name ?? "";
    _descriptionController.text = widget.homeworkDetails.description ?? "";
    _daysController.text =
        (widget.homeworkDetails.numberOfDays ??
                widget.homeworkDetails.remainingDays)
            .toString();

    // Pre-populate courses passed from previous screen (which has the real API data)
    selectedCourses = List.from(widget.initialCourses);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  void _onCoursesConfirmed(List<dynamic> courses) {
    setState(() {
      selectedCourses = courses.cast<TeacherCoursesModel>();
    });
  }

  void _onCourseRemoved(dynamic course) {
    setState(() {
      selectedCourses.removeWhere(
        (c) => c.id == (course as TeacherCoursesModel).id,
      );
    });
  }

  String _formatSubject(BuildContext context, SubjectModel? subject) {
    if (subject == null) return "";
    final parts = [
      subject.name,
      subject.gradeName,
      subject.term?.descriptions?.getNameByContext(context),
    ].where((e) => e != null && e.isNotEmpty).toList();

    return parts.join(" • ");
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeworkCubit, HomeworkStates>(
      listener: (context, state) {
        state.maybeWhen(
          success: (data) {
            if (data is List<TeacherCoursesModel>) {
              final courseId = widget.homeworkDetails.courseId ??
                  (widget.initialCourses.isNotEmpty
                      ? widget.initialCourses.first.id
                      : null);
              if (courseId != null) {
                final match = data.where((c) => c.id == courseId);
                if (match.isNotEmpty && match.first.subject != null) {
                  setState(() => selectedSubject = match.first.subject);
                }
              }
            }
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: InnerAppBar(
          backBt: true,
          backGroundColor: whiteColor,
          title: "resend".tr(),
          actions: [
            GoButton(
              fun: () {},
              enable: false,
              titleKey: 'ready_to_send'.tr(),
              w: 90,
              hi: 25,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              btColor: blue100,
              disableColor: blue100,
              textColor: blue400,
            ),
            SizedBox(width: edge),
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SubTitleText(text: "enter_homework_information".tr()),
              SizedBox(width: width.w, height: edge),
              InputText(
                title: "homework_name".tr(),
                hint: "enter_homework_name".tr(),
                controller: _nameController,
              ),
              SizedBox(height: edge * 0.75),
              InputText(
                title: "description".tr(),
                hint: "assignment_description".tr(),
                controller: _descriptionController,
                maxLine: 6,
              ),
              SizedBox(height: edge),
              // Subject field - ALWAYS disabled
              IgnorePointer(
                ignoring: true,
                child: Opacity(
                  opacity: 0.6,
                  child: BottomSheetButton(
                    backgroundColor: blue100,
                    valueText: selectedSubject == null
                        ? null
                        : _formatSubject(context, selectedSubject),
                    hint: "subject_hint".tr(),
                    title: "subject".tr(),
                    sheetBuilder: (sheetContext) {
                      final subjectCubit = context.read<SubjectCubit>();
                      return BlocProvider.value(
                        value: subjectCubit,
                        child: BlocBuilder<SubjectCubit, SubjectStates>(
                          builder: (builderContext, innerState) {
                            return BottomSheetList(
                              value: selectedSubject,
                              list: subjectCubit.subjectList ?? [],
                              itemTextBuilder: (context, item) {
                                return _formatSubject(
                                  context,
                                  item as SubjectModel,
                                );
                              },
                              onChange: (v) {},
                              loading: innerState.maybeWhen(
                                loading: () => true,
                                orElse: () => false,
                              ),
                              titleHint: "subjects".tr(),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: edge),
              // Courses field - editable (teacher can choose which courses to resend to)
              MultiSelectChipsButton(
                selectedItems: selectedCourses,
                hint: "select_target_courses".tr(),
                title: "target_courses".tr(),
                onRemove: _onCourseRemoved,
                sheetBuilder: (sheetContext) {
                  final cubit = context.read<HomeworkCubit>();
                  return BlocProvider.value(
                    value: cubit,
                    child: BlocBuilder<HomeworkCubit, HomeworkStates>(
                      builder: (builderContext, homeworkState) {
                        return BottomSheetMultiSelectList(
                          selectedValues: selectedCourses,
                          list: cubit.availableCourses,
                          loading: homeworkState is LoadingHomework,
                          titleHint: "select_target_courses".tr(),
                          onConfirm: _onCoursesConfirmed,
                        );
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: edge),
              // Attachment field - ALWAYS disabled
              TitleText(
                text: "homework_attachment".tr(),
                fontSize: 14,
                color: blue800,
              ),
              SizedBox(height: edge / 3),
              IgnorePointer(
                ignoring: true,
                child: Opacity(
                  opacity: 0.6,
                  child: Container(
                    decoration: BoxDecoration(
                      color: blue100,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 150,
                      decoration: DottedDecoration(
                        shape: Shape.box,
                        borderRadius: BorderRadius.circular(radiusInput),
                      ),
                      alignment: Alignment.center,
                      child: widget.homeworkDetails.attachmentUrl != null
                          ? isPdfAttachment(widget.homeworkDetails.attachmentUrl)
                              ? Padding(
                                  padding: EdgeInsets.all(edge / 2),
                                  child: PdfAttachmentCard(
                                    url: widget.homeworkDetails.attachmentUrl!.trim(),
                                    backgroundColor: blue100,
                                  ),
                                )
                              : ClipRRect(
                              borderRadius: BorderRadius.circular(radiusInput),
                              child: PressScale(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => FullScreenImageViewer(
                                        imageUrl: widget.homeworkDetails.attachmentUrl!,
                                        heroTag: widget.homeworkDetails.attachmentUrl!,
                                      ),
                                    ),
                                  );
                                },
                                child: SafeImageWidget(
                                  imageUrl: widget.homeworkDetails.attachmentUrl!,
                                  width: double.infinity,
                                  height: 150,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(Assets.svgsFileUploadIcon),
                                SizedBox(height: 12),
                                SubTitleText(
                                  text: "upload_file_hint".tr(),
                                  fontSize: 14,
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: edge),
              InputText(
                title: "time_period".tr(),
                hint: "enter_number_of_days".tr(),
                controller: _daysController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                suffixIcon: SizedBox(
                  width: 40,
                  child: Center(child: SubTitleText(text: "days".tr())),
                ),
              ),
              SizedBox(height: edge * 2),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: BlocConsumer<HomeworkCubit, HomeworkStates>(
            listener: (context, state) {
              if (state is CreateSuccessHomework) {
                if (_lastPressedIsDraft == true) {
                  context.pop(true);
                }
              } else if (state is ErrorHomework) {
                context.showErrorToast(state.message);
              }
            },
            builder: (context, state) {
              final isLoading = state is LoadingHomework;
              return Row(
                children: [
                  SizedBox(width: edge),
                  Expanded(
                    child: GoButton(
                      fun: () => _resendHomework(isDraft: true),
                      titleKey: "save".tr(),
                      btColor: secBlueColor,
                      textColor: mainBlueColor,
                      loading: isLoading && _lastPressedIsDraft == true,
                      enable: !isLoading,
                    ),
                  ),
                  SizedBox(width: edge),
                  Expanded(
                    child: GoButton(
                      fun: () => _resendHomework(isDraft: false),
                      titleKey: "send".tr(),
                      loading: isLoading && _lastPressedIsDraft == false,
                      enable: !isLoading,
                    ),
                  ),
                  SizedBox(width: edge),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _resendHomework({required bool isDraft}) {
    final isLoading = context.read<HomeworkCubit>().state is LoadingHomework;
    if (isLoading) return;

    // Never bail silently: both of these used to return with no feedback at all,
    // so the Send button simply did nothing and looked broken.
    if (_nameController.text.trim().isEmpty) {
      context.showErrorToast("enter_homework_name".tr());
      return;
    }
    if (selectedCourses.isEmpty) {
      context.showErrorToast("select_target_courses".tr());
      return;
    }

    final courseIds = selectedCourses.map((c) => c.id!).toList();

    if (isDraft) {
      setState(() {
        _lastPressedIsDraft = true;
      });

      context.read<HomeworkCubit>().resendHomework(
        widget.homeworkDetails.assignmentId ?? "",
        CreateHomeworkRequest(
          courseIds: courseIds,
          name: _nameController.text,
          description: _descriptionController.text,
          startDate: isDraft
              ? null
              : DateTime.now()
                    .add(const Duration(seconds: 2))
                    .toIso8601String(),
          numberOfDays: int.tryParse(_daysController.text) ?? 0,
          isDraft: true,
        ),
      );
    } else {
      showSendHomeworkBottomSheet(
        context,
        args: SendHomeworkArgs(
          isEditMode: false,
          isResendMode: true,
          assignmentId: widget.homeworkDetails.assignmentId,
          name: _nameController.text,
          description: _descriptionController.text,
          courseIds: courseIds,
          numberOfDays: int.tryParse(_daysController.text),
        ),
      );
    }
  }
}
