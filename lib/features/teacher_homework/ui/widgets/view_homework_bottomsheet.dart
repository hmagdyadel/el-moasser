import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/pdf_attachment_card.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../generated/assets.dart';
import '../../data/model/homework_model.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showViewHomeworkBottomSheet(BuildContext context, HomeworkItemModel homeworkDetails, {bool isStudent = false}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _ViewHomeworkBottomSheet(homeworkDetails: homeworkDetails, isStudent: isStudent),
  );
}

class _ViewHomeworkBottomSheet extends StatefulWidget {
  final HomeworkItemModel homeworkDetails;
  final bool isStudent;

  const _ViewHomeworkBottomSheet({required this.homeworkDetails, this.isStudent = false});

  @override
  State<_ViewHomeworkBottomSheet> createState() => _ViewHomeworkBottomSheetState();
}

class _ViewHomeworkBottomSheetState extends State<_ViewHomeworkBottomSheet> {
  String? get _description => widget.homeworkDetails.displayDescription;

  String get _attachmentUrl => widget.homeworkDetails.attachmentUrl?.trim() ?? '';

  bool get _attachmentIsPdf => isPdfAttachment(_attachmentUrl);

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
              TitleText(
                text: widget.homeworkDetails.name ?? "",
                fontSize: 18, 
                color: mainBlueColor,
              ),
              SizedBox(height: edge * 0.55),
              Row(
                children: [
                  SubTitleText(
                    text: widget.homeworkDetails.startDate != null
                        ? "sent_since".tr(args: [DateFormat('dd MMMM yyyy', Intl.getCurrentLocale()).format(widget.homeworkDetails.startDate!)])
                        : "ready_to_send_date".tr(),
                    fontSize: 13,
                    color: blue600,
                  ),
                ],
              ),
              // The assignment description used to be visible only in the
              // teacher's edit sheet. It's part of the assignment payload for
              // both roles, so it's rendered here — between the "sent since"
              // date and the attachment — for teacher and student alike.
              if (_description != null) ...[
                SizedBox(height: edge * 0.5),
                // A long description must not push the attachment off-screen:
                // the bottom sheet sizes itself to its content, so the text
                // scrolls inside a bounded box instead.
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 120),
                  child: SingleChildScrollView(
                    child: SubTitleText(
                      text: _description!,
                      fontSize: 14,
                      color: blue700,
                      align: TextAlign.start,
                    ),
                  ),
                ),
              ],
              SizedBox(height: edge * 0.75),
              if (_attachmentIsPdf)
                PdfAttachmentCard(url: _attachmentUrl)
              else
                ClipRRect(
                  borderRadius: BorderRadius.circular(radiusInput),
                  child: PressScale(
                    onTap: () {
                      final imageUrl = widget.homeworkDetails.attachmentUrl ?? '';
                      if (imageUrl.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FullScreenImageViewer(
                              imageUrl: imageUrl,
                              heroTag: imageUrl,
                            ),
                          ),
                        );
                      }
                    },
                    child: SafeImageWidget(
                      imageUrl: widget.homeworkDetails.attachmentUrl ?? '',
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.contain,
                      fallbackWidget: Image.asset(Assets.imagesHomework, width: double.infinity, height: 250, fit: BoxFit.contain),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

}
