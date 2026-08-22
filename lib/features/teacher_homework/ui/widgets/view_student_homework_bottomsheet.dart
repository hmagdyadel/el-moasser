import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../core/theming/widgets/pdf_attachment_card.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../generated/assets.dart';
import '../../data/model/homework_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showViewStudentHomeworkBottomSheet(BuildContext context, StudentHomeworkModel student) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _ViewStudentHomeworkBottomSheet(student: student),
  );
}

class _ViewStudentHomeworkBottomSheet extends StatefulWidget {
  final StudentHomeworkModel student;

  const _ViewStudentHomeworkBottomSheet({required this.student});

  @override
  State<_ViewStudentHomeworkBottomSheet> createState() => _ViewStudentHomeworkBottomSheetState();
}

class _ViewStudentHomeworkBottomSheetState extends State<_ViewStudentHomeworkBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(edge),
          color: whiteColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              XButton(
                onTap: () {
                  context.pop();
                },
              ),
              SizedBox(height: edge * 0.55),
              TitleText(text: "student_assignment_solution".tr(),fontSize: 18,color: mainBlueColor,),
              SizedBox(height: edge * 0.55),
              Container(
                padding: EdgeInsets.all(edge * 0.75),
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
                            width: 50,
                            height: 50,
                            child: profileImageWidget(
                              widget.student.studentImage ?? "",
                              isMale: true,
                              isTeacher: false,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: edge * 0.5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleText(text: widget.student.studentName ?? "", fontSize: 18, color: mainBlueColor),
                        SizedBox(height: edge * 0.55),
                        SubTitleText(
                          text: "sent_since".tr(args: [widget.student.formattedTime]),
                          fontSize: 13,
                          color: blue600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: edge * 0.75),
              if (widget.student.reply != null && widget.student.reply!.isNotEmpty) ...[
                SubTitleText(
                  text: widget.student.reply!,
                  color: blue800,
                  fontSize: 16,
                  align: TextAlign.start,
                ),
                SizedBox(height: edge * 0.75),
              ],
              if (widget.student.responseAttachmentUrl != null && widget.student.responseAttachmentUrl!.isNotEmpty) ...[
                // Students may answer with a PDF as well as an image; an image
                // widget can only fall back to a placeholder for one.
                if (isPdfAttachment(widget.student.responseAttachmentUrl))
                  PdfAttachmentCard(url: widget.student.responseAttachmentUrl!.trim())
                else
                  // Tapping opens the full-screen viewer, like the homework
                  // attachment sheet and the student's own details screen.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(radiusInput),
                    child: PressScale(
                      onTap: () {
                        final imageUrl = widget.student.responseAttachmentUrl!;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FullScreenImageViewer(
                              imageUrl: imageUrl,
                              heroTag: imageUrl,
                            ),
                          ),
                        );
                      },
                      child: SafeImageWidget(
                        imageUrl: widget.student.responseAttachmentUrl!,
                        width: double.infinity,
                        height: 300,
                        fit: BoxFit.contain,
                        fallbackWidget: Image.asset(Assets.imagesHomework, width: 75, height: 75, fit: BoxFit.cover),
                      ),
                    ),
                  ),
              ] else if (widget.student.reply == null || widget.student.reply!.isEmpty) ...[
                Center(
                  child: SubTitleText(
                    text: "no_attachment".tr(),
                    color: blue500,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
