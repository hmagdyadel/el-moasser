import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/model/channel_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SharedPDF extends StatelessWidget {
  final MessageModel message;
  final int totalCourseCount;
  final bool isStudent;

  const SharedPDF({super.key, required this.message,required this.totalCourseCount, this.isStudent = false});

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
            PressScale(
              onTap: (){
                // The pdfViewerScreen route expects a map with `learningObject`
                // and `isRTL`; passing a bare model made the router's
                // `arguments as Map` cast throw, so the PDF never opened.
                context.pushNamed(
                  Routes.pdfViewerScreen,
                  arguments: {
                    'learningObject': LearningObjectModel(
                      mediaFile: message.attachmentUrl,
                      name: message.attachmentUrl?.split('/').last,
                    ),
                    'isRTL': context.locale.languageCode == 'ar',
                  },
                );
              },
              child:  Container(
                padding: EdgeInsets.all(edge / 2),
                decoration: BoxDecoration(
                  color: blue100,
                  borderRadius: BorderRadius.circular(radiusInput),
                ),
                child: Row(
                  children: [

                    SvgPicture.asset(Assets.svgsPdf,width: 30,height: 30,),
                    SizedBox(width: edge / 2),
                    Expanded(
                      child: SubTitleText(
                        text: message.attachmentUrl!.split('/').last,
                        color: blue800,
                        align: .start,
                      ),
                    ),
                  ],
                ),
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
