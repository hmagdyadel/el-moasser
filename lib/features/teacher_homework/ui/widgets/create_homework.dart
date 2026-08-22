import 'dart:io';

import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/inner_app_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/features/subjects/logic/subject_cubit.dart';
import 'package:el_moasser_app/features/subjects/logic/subject_states.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/mixins/pick_up_mixin.dart';
import '../../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../../core/theming/widgets/bottom_sheet_multi_select_list.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/multi_select_chips_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../data/model/create_homework_request.dart';
import '../../logic/homework_cubit.dart';
import '../../logic/homework_states.dart';
import '../../../../core/routing/route_arguments.dart';
import 'send_homework_bottomsheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class CreateHomework extends StatefulWidget {
  final TeacherCoursesModel? initialCourse;

  const CreateHomework({super.key, this.initialCourse});

  @override
  State<CreateHomework> createState() => _CreateHomeworkState();
}

class _CreateHomeworkState extends State<CreateHomework>  with FilePickerMixin{
  /// The selected courses for this homework.
  List<TeacherCoursesModel> selectedCourses = [];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _daysController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  File? _selectedFile;
  bool? _lastPressedIsDraft;

  @override
  void dispose() {
    _nameController.dispose();
    _daysController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// The selected subject
  SubjectModel? selectedSubject;

  @override
  void initState() {
    super.initState();
    context.read<SubjectCubit>().filterSubjects();
    if (widget.initialCourse != null) {
      selectedSubject = widget.initialCourse!.subject;
      selectedCourses = [widget.initialCourse!];
      context.read<HomeworkCubit>().getHomeworkCourses(subjectId: selectedSubject?.id);
    } else {
      context.read<HomeworkCubit>().getHomeworkCourses();
    }
  }

  void _onCoursesConfirmed(List<dynamic> courses) {
    setState(() {
      selectedCourses = courses.cast<TeacherCoursesModel>();
    });
  }

  void _onCourseRemoved(dynamic course) {
    setState(() {
      selectedCourses.removeWhere((c) => c.id == (course as TeacherCoursesModel).id);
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
          createSuccess: () {
            // Only the draft ("save") path is owned here. The send path runs
            // through the bottom sheet, which handles its own navigation.
            if (_lastPressedIsDraft == true) {
              Navigator.pop(context, true);
            }
          },
          // The draft path had no error handler, so a rejected save (oversized
          // attachment, too-long description) failed silently here — the send
          // path reports through the bottom sheet, which has its own listener.
          error: (message) {
            if (_lastPressedIsDraft == true) context.showErrorToast(message);
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: InnerAppBar(
          backBt: true,
          backGroundColor: whiteColor,
          title: "create_new_homework".tr(),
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
              SizedBox(height: edge),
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
              BlocConsumer<SubjectCubit, SubjectStates>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (data) {
                      final subjects = context.read<SubjectCubit>().subjectList ?? [];
                      if (subjects.length == 1 && selectedSubject == null && widget.initialCourse == null) {
                        setState(() {
                          selectedSubject = subjects.first;
                          selectedCourses.clear();
                        });
                        context.read<HomeworkCubit>().getHomeworkCourses(subjectId: selectedSubject?.id);
                      }
                    },
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  final subjectCubit = context.read<SubjectCubit>();
                  final subjects = subjectCubit.subjectList ?? [];
                  final bool disableSubject = widget.initialCourse != null || subjects.length == 1;

                  return IgnorePointer(
                    ignoring: disableSubject,
                    child: Opacity(
                      opacity: disableSubject ? 0.6 : 1.0,
                      child: BottomSheetButton(
                        backgroundColor: disableSubject ? blue100 : null,
                        valueText: selectedSubject == null ? null : _formatSubject(context, selectedSubject),
                        hint: "subject_hint".tr(),
                        title: "subject".tr(),
                        canOpen: !disableSubject,
                        sheetBuilder: (sheetContext) {
                          return BlocProvider.value(
                            value: subjectCubit,
                            child: BlocBuilder<SubjectCubit, SubjectStates>(
                              builder: (builderContext, innerState) {
                                return BottomSheetList(
                                  value: selectedSubject,
                                  list: subjects,
                                  itemTextBuilder: (context, item) {
                                    return _formatSubject(context, item as SubjectModel);
                                  },
                                  onChange: (v) {
                                    final selected = v as SubjectModel;
                                    setState(() {
                                      selectedSubject = selected;
                                      selectedCourses.clear();
                                    });
                                    context.read<HomeworkCubit>().getHomeworkCourses(subjectId: selected.id);
                                    Navigator.pop(context);
                                  },
                                  loading: innerState.maybeWhen(loading: () => true, orElse: () => false),
                                  titleHint: "subjects".tr(),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: edge),
              BlocConsumer<HomeworkCubit, HomeworkStates>(
                listener: (context, state) {
                  final courses = context.read<HomeworkCubit>().availableCourses;
                  if (courses.length == 1 && selectedCourses.isEmpty && widget.initialCourse == null) {
                    setState(() {
                      selectedCourses = [courses.first];
                    });
                  }
                },
                builder: (context, homeworkState) {
                  final cubit = context.read<HomeworkCubit>();
                  final courses = cubit.availableCourses;
                  final bool disableCourses = widget.initialCourse != null || courses.length == 1;

                  return IgnorePointer(
                    ignoring: disableCourses,
                    child: Opacity(
                      opacity: disableCourses ? 0.6 : 1.0,
                      child: MultiSelectChipsButton(
                        backgroundColor: disableCourses ? blue100 : null,
                        selectedItems: selectedCourses,
                        hint: "select_target_courses".tr(),
                        title: "target_courses".tr(),
                        canOpen: !disableCourses,
                        onRemove: disableCourses ? null : _onCourseRemoved,
                        sheetBuilder: (sheetContext) {
                          return BlocProvider.value(
                            value: cubit,
                            child: BlocBuilder<HomeworkCubit, HomeworkStates>(
                              builder: (builderContext, innerState) {
                                return BottomSheetMultiSelectList(
                                  selectedValues: selectedCourses,
                                  list: courses,
                                  loading: innerState is LoadingHomework,
                                  titleHint: "select_target_courses".tr(),
                                  onConfirm: _onCoursesConfirmed,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: edge),
              TitleText(text: "homework_attachment".tr(), fontSize: 14, color: blue800),
              SizedBox(height: edge / 3),
              PressScale(
                onTap: () async {
                  final pickedFile = await pickFile(
                    allowedExtensions: ['png', 'jpg', 'jpeg', 'pdf'],
                  );

                  if (pickedFile != null) {
                    setState(() {
                      _selectedFile = File(pickedFile.path);
                    });
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 150,
                  decoration: DottedDecoration(
                    shape: Shape.box,
                    borderRadius: BorderRadius.circular(radiusInput),
                  ),
                  alignment: Alignment.center,
                  child:
                      _selectedFile != null &&
                          (_selectedFile!.path.toLowerCase().endsWith('.jpg') ||
                              _selectedFile!.path.toLowerCase().endsWith('.png') ||
                              _selectedFile!.path.toLowerCase().endsWith('.jpeg'))
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(radiusInput),
                          child: Image.file(
                            _selectedFile!,
                            width: double.infinity,
                            height: 150,
                            fit: BoxFit.contain,
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(Assets.svgsFileUploadIcon),
                            SizedBox(height: 12),
                            SubTitleText(
                              text: _selectedFile != null
                                  ? _selectedFile!.path.split(Platform.pathSeparator).last
                                  : "upload_file_hint".tr(),
                              fontSize: 14,
                            ),
                          ],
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
          child: BlocBuilder<HomeworkCubit, HomeworkStates>(
            builder: (context, state) {
              final isLoading = state is LoadingHomework;
              return Row(
                children: [
                  SizedBox(width: edge),
                  Expanded(
                    child: GoButton(
                      fun: () => _submitHomework(isDraft: false),
                      titleKey: "send_homework".tr(),
                      loading: isLoading && _lastPressedIsDraft == false,
                      enable: !isLoading,
                    ),
                  ),
                  SizedBox(width: edge),
                  Expanded(
                    child: GoButton(
                      fun: () => _submitHomework(isDraft: true),
                      titleKey: "save".tr(),
                      btColor: secBlueColor,
                      textColor: mainBlueColor,
                      loading: isLoading && _lastPressedIsDraft == true,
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

  void _submitHomework({required bool isDraft}) {
    final isLoading = context.read<HomeworkCubit>().state is LoadingHomework;
    if (isLoading) return;

    // These used to fail silently — the button simply did nothing. Each says
    // what is missing now, including the attachment, which is required so an
    // assignment never falls back to the placeholder image.
    if (_nameController.text.trim().isEmpty) {
      context.showErrorToast("homework_name_required".tr());
      return;
    }
    if (selectedCourses.isEmpty) {
      context.showErrorToast("target_courses_required".tr());
      return;
    }
    if (_selectedFile == null) {
      context.showErrorToast("attachment_required".tr());
      return;
    }

    final courseIds = selectedCourses.map((c) => c.id!).toList();

    if (isDraft) {
      setState(() {
        _lastPressedIsDraft = true;
      });

      context.read<HomeworkCubit>().createHomework(
        CreateHomeworkRequest(
          courseIds: courseIds,
          name: _nameController.text,
          description: _descriptionController.text,
          attachment: _selectedFile,
          startDate: isDraft ? null : DateTime.now().add(const Duration(seconds: 2)).toIso8601String(),
          numberOfDays: int.tryParse(_daysController.text) ?? 0,
          isDraft: true,
        ),
      );
    } else {
      showSendHomeworkBottomSheet(
        context,
        args: SendHomeworkArgs(
          isEditMode: false,
          name: _nameController.text,
          description: _descriptionController.text,
          attachment: _selectedFile,
          courseIds: courseIds,
          numberOfDays: int.tryParse(_daysController.text),
        ),
      );
    }
  }
}
