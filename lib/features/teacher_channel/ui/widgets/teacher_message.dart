import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/model/channel_response.dart';

/// Plain-text channel message bubble. The reaction badge is added by the
/// message list (see [MessageReactionBadge]) so every message type shows it
/// consistently.
class TeacherMessage extends StatelessWidget {
  final MessageModel message;
  final int totalCourseCount;
  final bool isStudent;
  const TeacherMessage({super.key, required this.message, required this.totalCourseCount, this.isStudent = false});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(edge),
        decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge / 2),
            SubTitleText(
              text: message.text ?? "",
              color: blue800,
              align: TextAlign.start,
            ),
            SizedBox(height: edge / 2),
            Row(
              children: [
                const SizedBox(width: 4),
                if (!isStudent) ...[
                  TitleText(text: message.totalSeenCount?.toString() ?? "0", color: blue500, fontSize: 16),
                  SubTitleText(text: "/${totalCourseCount == 0 ? 1 : totalCourseCount} ${"read_".tr()}", color: blue500, fontSize: 14),
                ],
                const Spacer(),
                SubTitleText(text: _formatDate(message.createdAt), color: blue500, fontSize: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return "";
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat.jm().format(date);
    } catch (e) {
      return "";
    }
  }
}
