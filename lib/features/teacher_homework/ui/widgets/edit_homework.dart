import 'dart:io';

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

import '../../../../core/mixins/pick_up_mixin.dart';
import '../../../../core/routing/route_arguments.dart';
import '../../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../../core/theming/widgets/bottom_sheet_multi_select_list.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/multi_select_chips_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../data/model/edit_homework_request.dart';
import '../../data/model/homework_model.dart';
import '../../logic/homework_cubit.dart';
import '../../logic/homework_states.dart';
import 'send_homework_bottomsheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class EditHomework extends StatefulWidget {
  final HomeworkItemModel homeworkDetails;
  final bool editAllCourses;
  final List<TeacherCoursesModel> initialCourses;

  const EditHomework({
    super.key,
    required this.homeworkDetails,
    required this.editAllCourses,
    required this.initialCourses,
  });

  @override
  State<EditHomework> createState() => _EditHomeworkState();
}

class _EditHomeworkState extends State<EditHomework> with FilePickerMixin {
  /// The selected courses for this homework.
  List<TeacherCoursesModel> selectedCourses = [];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _daysController = TextEditingController();
  File? _selectedFile;
  bool? _lastPressedIsDraft;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  /// The selected subject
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

    if (widget.homeworkDetails.id != null) {
      context.read<HomeworkCubit>().getHomeworkDetails(
        homeworkId: widget.homeworkDetails.id!,
      );
    }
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
    final isDraft = widget.homeworkDetails.isDraft == true;

    return BlocListener<HomeworkCubit, HomeworkStates>(
      listener: (context, state) {
        state.maybeWhen(
          success: (data) {
            if (data is HomeworkDetailModel) {
              if (data.description != null &&
                  _descriptionController.text.isEmpty) {
                setState(() => _descriptionController.text = data.description!);
              }
            } else if (data is List<TeacherCoursesModel>) {
              // The subject is fixed by the assignment's course — derive it from
              // the loaded courses so it always matches the course, instead of
              // showing an unrelated subject.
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
          title: "edit_assignment".tr(),
          actions: [
            if (widget.homeworkDetails.status == HomeworkStatus.sent)
              GoButton(
                fun: () {},
                titleKey: 'sent'.tr(),
                w: 90,
                hi: 25,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                btColor: mainBlueColor,
                textColor: whiteColor,
                icon: Icon(Icons.check, color: whiteColor, size: 16),
              )
            else if (widget.homeworkDetails.status == HomeworkStatus.scheduled)
              GoButton(
                fun: () {},
                enable: false,
                titleKey: 'scheduled'.tr(),
                w: 90,
                hi: 25,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                btColor: mainOrangeColor,
                disableColor: mainOrangeColor,
                textColor: whiteColor,
                icon: SvgPicture.asset(
                  Assets.svgsProgressEnd,
                  colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
                  width: 12,
                  height: 12,
                ),
              )
            else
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
              IgnorePointer(
                // The subject is bound to the assignment's course and must not
                // be changed while editing (changing it would break the course
                // association). Always read-only here.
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
                              onChange: (v) {
                                final selected = v as SubjectModel;
                                setState(() {
                                  selectedSubject = selected;
                                  selectedCourses.clear();
                                });
                                context
                                    .read<HomeworkCubit>()
                                    .getHomeworkCourses(subjectId: selected.id);
                                Navigator.pop(context);
                              },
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
              IgnorePointer(
                ignoring: !isDraft,
                child: Opacity(
                  opacity: isDraft ? 1.0 : 0.6,
                  child: MultiSelectChipsButton(
                    backgroundColor: !isDraft ? blue100 : null,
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
                ),
              ),
              SizedBox(height: edge),
              TitleText(
                text: "homework_attachment".tr(),
                fontSize: 14,
                color: blue800,
              ),
              SizedBox(height: edge / 3),
              IgnorePointer(
                ignoring: !isDraft,
                child: Opacity(
                  opacity: isDraft ? 1.0 : 0.6,
                  child: PressScale(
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
                      decoration: BoxDecoration(
                        color: !isDraft ? blue100 : null,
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
                        child:
                            _selectedFile != null &&
                                (_selectedFile!.path.toLowerCase().endsWith(
                                      '.jpg',
                                    ) ||
                                    _selectedFile!.path.toLowerCase().endsWith(
                                      '.png',
                                    ) ||
                                    _selectedFile!.path.toLowerCase().endsWith(
                                      '.jpeg',
                                    ))
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  radiusInput,
                                ),
                                child: PressScale(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => FullScreenImageViewer(
                                          imageFile: _selectedFile,
                                          heroTag: _selectedFile!.path,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Image.file(
                                    _selectedFile!,
                                    width: double.infinity,
                                    height: 150,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              )
                            : widget.homeworkDetails.attachmentUrl != null &&
                                  _selectedFile == null
                            ? isPdfAttachment(widget.homeworkDetails.attachmentUrl)
                                ? Padding(
                                    padding: EdgeInsets.all(edge / 2),
                                    child: PdfAttachmentCard(
                                      url: widget.homeworkDetails.attachmentUrl!.trim(),
                                      backgroundColor: blue100,
                                    ),
                                  )
                                : ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  radiusInput,
                                ),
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
                                    imageUrl:
                                        widget.homeworkDetails.attachmentUrl!,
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
                                    text: _selectedFile != null
                                        ? _selectedFile!.path
                                              .split(Platform.pathSeparator)
                                              .last
                                        : "upload_file_hint".tr(),
                                    fontSize: 14,
                                  ),
                                ],
                              ),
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
                // The send bottom sheet handles its own pops. For the
                // draft-save path and the direct-save path (sent/scheduled)
                // we pop here.
                if (_lastPressedIsDraft != null) {
                  context.pop(true); // Go back to list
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
                  if (isDraft) ...[
                    Expanded(
                      child: GoButton(
                        fun: () => _editHomework(isDraft: true),
                        titleKey: "save".tr(),
                        btColor: secBlueColor,
                        textColor: mainBlueColor,
                        loading: isLoading && _lastPressedIsDraft == true,
                      ),
                    ),
                    SizedBox(width: edge),
                    Expanded(
                      child: GoButton(
                        fun: () => _editHomework(isDraft: false),
                        titleKey: "send".tr(),
                        loading: isLoading && _lastPressedIsDraft == false,
                      ),
                    ),
                  ] else ...[
                    Expanded(
                      child: GoButton(
                        fun: () => _editHomework(isDraft: false),
                        titleKey: "save".tr(),
                        loading: isLoading && _lastPressedIsDraft == false,
                      ),
                    ),
                  ],
                  SizedBox(width: edge),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _editHomework({required bool isDraft}) {
    // Silent returns before — each case now says what is missing. The
    // attachment counts as present when the assignment already carries one on
    // the server and the teacher hasn't replaced it.
    if (_nameController.text.trim().isEmpty) {
      context.showErrorToast("homework_name_required".tr());
      return;
    }
    final existingAttachment = widget.homeworkDetails.attachmentUrl;
    final hasAttachment = _selectedFile != null ||
        (existingAttachment != null && existingAttachment.isNotEmpty);
    if (!hasAttachment) {
      context.showErrorToast("attachment_required".tr());
      return;
    }

    final courseId = widget.editAllCourses
        ? null
        : widget.homeworkDetails.courseId;

    if (isDraft) {
      setState(() {
        _lastPressedIsDraft = true;
      });

      // startDate is deliberately not sent: the endpoint rejects one in the
      // past, and an already-shared assignment's is always in the past, so
      // echoing the stored value back failed every edit of a sent assignment
      // with "the start date cannot be in the past". This screen has no date
      // picker either — the value was never the teacher's to change — and an
      // omitted field reads as "leave unchanged" server side, which is what
      // editing a name or a description should do. Scheduling belongs to the
      // send and resend sheets, which set a fresh date. Matches the same
      // omission in HomeworkCubit._updateArchiveState.
      final request = EditHomeworkRequest(
        courseId: courseId,
        name: _nameController.text,
        description: _descriptionController.text,
        attachment: _selectedFile,
        numberOfDays:
            int.tryParse(_daysController.text) ??
            (widget.homeworkDetails.numberOfDays ??
                widget.homeworkDetails.remainingDays),
        isDraft: true,
      );

      if (widget.homeworkDetails.assignmentId != null) {
        context.read<HomeworkCubit>().editHomework(
          widget.homeworkDetails.assignmentId!,
          request,
        );
      }
    } else if (widget.homeworkDetails.status == HomeworkStatus.sent ||
               widget.homeworkDetails.status == HomeworkStatus.scheduled) {
      // Already-sent / scheduled homework: save changes directly without
      // showing the send-now / schedule bottom sheet.
      setState(() {
        _lastPressedIsDraft = false;
      });

      // startDate is deliberately not sent: the endpoint rejects one in the
      // past, and an already-shared assignment's is always in the past, so
      // echoing the stored value back failed every edit of a sent assignment
      // with "the start date cannot be in the past". This screen has no date
      // picker either — the value was never the teacher's to change — and an
      // omitted field reads as "leave unchanged" server side, which is what
      // editing a name or a description should do. Scheduling belongs to the
      // send and resend sheets, which set a fresh date. Matches the same
      // omission in HomeworkCubit._updateArchiveState.
      final request = EditHomeworkRequest(
        courseId: courseId,
        name: _nameController.text,
        description: _descriptionController.text,
        attachment: _selectedFile,
        numberOfDays:
            int.tryParse(_daysController.text) ??
            (widget.homeworkDetails.numberOfDays ??
                widget.homeworkDetails.remainingDays),
        isDraft: false,
      );

      if (widget.homeworkDetails.assignmentId != null) {
        context.read<HomeworkCubit>().editHomework(
          widget.homeworkDetails.assignmentId!,
          request,
        );
      }
    } else {
      showSendHomeworkBottomSheet(
        context,
        args: SendHomeworkArgs(
          isEditMode: true,
          name: _nameController.text,
          description: _descriptionController.text,
          attachment: _selectedFile,
          assignmentId: widget.homeworkDetails.assignmentId,
          singleCourseId: courseId,
          numberOfDays:
              int.tryParse(_daysController.text) ??
              (widget.homeworkDetails.numberOfDays ??
                  widget.homeworkDetails.remainingDays),
        ),
      );
    }
  }
}
