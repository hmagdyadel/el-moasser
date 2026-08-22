import 'dart:io';

import 'package:collection/collection.dart';
import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/time_helper.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/pdf_attachment_card.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../generated/assets.dart';
import '../../../../core/mixins/pick_up_mixin.dart';
import '../../../teacher_homework/data/model/homework_model.dart';
import '../../../teacher_homework/ui/widgets/homework_banner.dart';
import '../../logic/student_assignments_cubit.dart';
import '../../logic/student_assignments_state.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class StudentHomeworkDetailsScreen extends StatefulWidget  {
  final HomeworkItemModel homework;

  const StudentHomeworkDetailsScreen({super.key, required this.homework});

  @override
  State<StudentHomeworkDetailsScreen> createState() => _StudentHomeworkDetailsScreenState();
}

class _StudentHomeworkDetailsScreenState extends State<StudentHomeworkDetailsScreen> with FilePickerMixin {
  final TextEditingController _descriptionController = TextEditingController();
  File? _selectedFile;

  /// The assignment as the server last reported it.
  ///
  /// The list that pushed this screen can be out of date: a submit that reaches
  /// the server but whose response never gets back (a dropped connection on a
  /// large attachment, for one) leaves the list still saying "not submitted".
  /// Reopening then showed an editable form that the server rejects as already
  /// submitted, so the status is refreshed on open and after a failed submit.
  late HomeworkItemModel _detail = widget.homework;

  /// True only while the student's own submit is in flight, so the background
  /// status refresh doesn't put the submit button into a loading state.
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _refreshStatus();
  }

  void _refreshStatus() {
    final courseId = _detail.courseId;
    if (courseId == null || courseId.isEmpty) return;
    context.read<StudentAssignmentsCubit>().getStudentAssignments(courseId);
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final detail = _detail;

    return BlocConsumer<StudentAssignmentsCubit, StudentAssignmentsState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (assignments) {
            final fresh = assignments.firstWhereOrNull((a) => a.id == _detail.id);
            if (fresh != null && mounted) setState(() => _detail = fresh);
          },
          submitSuccess: () {
            _isSubmitting = false;
            Navigator.pop(context, true);
            context.showSuccessToast("assignment_submitted_successfully".tr());
          },
          error: (message) {
            final wasSubmitting = _isSubmitting;
            _isSubmitting = false;
            context.showErrorToast(message);
            // The submit may have been refused because an earlier attempt
            // already registered on the server. Refresh so the screen shows the
            // real state — the submitted answer, read-only — instead of a form
            // that can never go through.
            if (wasSubmitting) _refreshStatus();
          },
        );
      },
      builder: (context, state) {
        final isLoading = _isSubmitting && state.maybeWhen(loading: () => true, orElse: () => false);
        final isResponded = detail.studentStatus == "respond";
        // Once the due date passes the assignment can no longer be solved, so
        // the reply field and submit button are locked. The API's canRespond
        // is the authority; canStudentRespond falls back to the due date.
        final isLocked = !isResponded && !detail.canStudentRespond;

        // Only when it actually differs: assigning text resets the selection
        // and sends the field back to the top, so a rebuild mid-read would
        // yank a long reply out from under the student scrolling through it.
        final submittedReply = detail.tracker?.reply ?? "";
        if (isResponded && _descriptionController.text != submittedReply) {
          _descriptionController.text = submittedReply;
        }

        return Scaffold(
          appBar: InnerAppBar(
            title: detail.name ?? "",
            backGroundColor: whiteColor,
            backBt: true,
            actions: [
              if (!isResponded)
                Container(
                  padding: EdgeInsets.symmetric(vertical: edge * 0.15, horizontal: edge * 0.4),
                  decoration: BoxDecoration(
                    color: errorBackgroundColor,
                    borderRadius: BorderRadius.circular(radiusInput * 2.2),
                  ),
                  child: SubTitleText(
                    // Days while far out, then hours, then minutes, then
                    // "expired" — same countdown as the exams tab.
                    text: TimeHelper.getTimeRemaining(detail.endDate, context).text,
                    fontSize: 12,
                    color: mainRedColor,
                  ),
                ),
              if (!isResponded) SizedBox(width: edge),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeworkBanner(detail: detail, isStudent: true),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      TitleText(text: "homework_attachment".tr(), fontSize: 14, color: blue800),
                      SizedBox(height: edge / 3),
                      Container(
                        width: double.infinity,
                        height: 150,
                        decoration: DottedDecoration(
                          shape: Shape.box,
                          borderRadius: BorderRadius.circular(radiusInput),
                        ),
                        alignment: Alignment.center,
                        child: isResponded
                            ? (detail.tracker?.attachmentUrl != null && detail.tracker!.attachmentUrl!.isNotEmpty
                                // A solution may be uploaded as a PDF — the file
                                // picker allows it — and Image.network can only
                                // fail on one.
                                ? isPdfAttachment(detail.tracker!.attachmentUrl)
                                    ? Padding(
                                        padding: EdgeInsets.all(edge / 2),
                                        child: PdfAttachmentCard(
                                          url: detail.tracker!.attachmentUrl!.trim(),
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
                                              imageUrl: detail.tracker!.attachmentUrl,
                                              heroTag: detail.tracker!.attachmentUrl!,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Image.network(
                                        detail.tracker!.attachmentUrl!,
                                        width: double.infinity,
                                        height: 150,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(Assets.svgsFileUploadIcon),
                                      SizedBox(height: 12),
                                      SubTitleText(
                                        text: "no_attachment".tr(),
                                        fontSize: 14,
                                      ),
                                    ],
                                  ))
                            : GestureDetector(
                                onTap: isLocked ? null : () async {
                                  final pickedFile = await pickFile(
                                    allowedExtensions: ['png', 'jpg', 'jpeg', 'pdf'],
                                  );

                                  if (pickedFile != null) {
                                    setState(() {
                                      _selectedFile = File(pickedFile.path);
                                    });
                                  }
                                },
                                child: _selectedFile != null &&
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
                      SizedBox(height: edge * 0.75),
                      InputText(
                        title: "description".tr(),
                        hint: "assignment_description".tr(),
                        controller: _descriptionController,
                        maxLine: 6,
                        // A submitted comment is read-only rather than
                        // disabled. A disabled field takes no focus and no
                        // gestures, so a reply longer than the six lines on
                        // show was clipped with no way to reach the rest of it
                        // — the student could not read back what they wrote.
                        // readOnly still refuses edits but scrolls and selects.
                        //
                        // Expired-without-answering stays disabled: there is
                        // nothing in the field to read.
                        enable: !isLocked,
                        isReadOnly: isResponded,
                        // Pinned to the disabled fill so a read-only reply
                        // still reads as locked instead of looking editable.
                        fillColor: (isResponded || isLocked) ? blue100 : null,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: edge),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.all(edge),
            child: Builder(
              builder: (context) {
                return GoButton(
                  fun: (isResponded || isLocked) ? null : () {
                    // Required, so a submitted solution always has something to
                    // show instead of falling back to the placeholder image.
                    if (_selectedFile == null) {
                      context.showErrorToast("solution_attachment_required".tr());
                      return;
                    }
                    setState(() => _isSubmitting = true);
                    context.read<StudentAssignmentsCubit>().respondToAssignment(
                      assignmentId: detail.id ?? '',
                      reply: _descriptionController.text,
                      attachmentPath: _selectedFile?.path,
                    );
                  },
                  btColor: isResponded ? secGreenColor : (isLocked ? blue100 : mainBlueColor),
                  disableColor: isResponded ? secGreenColor : blue100,
                  titleKey: isResponded
                      ? "assignment_sent_successfully".tr()
                      : (isLocked ? "expired".tr() : "submit_assignment".tr()),
                  textColor: isResponded ? mainGreenColor : (isLocked ? blue400 : whiteColor),
                  loading: isLoading,
                  icon: isResponded ? SvgPicture.asset(Assets.svgsSuccessIcon) : null,
                );
              },
            ),
          ),
        );
      },
    );
  }
}
