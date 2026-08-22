import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../data/model/channel_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SharedLImage extends StatelessWidget {
  final MessageModel message;
  final int totalCourseCount;
  final bool isStudent;

  const SharedLImage({super.key, required this.message,required this.totalCourseCount, this.isStudent = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge / 2),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SubTitleText(
            text: message.text ?? "",
            color: blue800,
          ),
          SizedBox(height: edge / 2),
            Container(
              padding: EdgeInsets.all(edge / 2),
              decoration: BoxDecoration(
                color: blue100,
                borderRadius: BorderRadius.circular(radiusInput),
              ),
              child: PressScale(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FullScreenImageViewer(
                        imageUrl: message.attachmentUrl!,
                        heroTag: message.attachmentUrl!,
                      ),
                    ),
                  );
                },
                child: Image.network(message.attachmentUrl!,fit: BoxFit.contain,),
              ),
            ),
          SizedBox(height: edge / 2),
          Row(
            children: [
              SizedBox(width: 4),
              if (!isStudent) ...[
                TitleText(
                  text: message.totalSeenCount?.toString()??"0",
                  color: blue500,
                  fontSize: 16,
                ),
                SubTitleText(
                  text: "/${totalCourseCount == 0 ? 1 : totalCourseCount} ${"read_".tr()}",
                  color: blue500,
                  fontSize: 14,
                ),
              ],
              Spacer(),
              SubTitleText(
                text: _formatDate(message.createdAt),
                color: blue500,
                fontSize: 14,
              ),
            ],
          )
        ],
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
