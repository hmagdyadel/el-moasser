import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../subjects/data/model/subject_list_response.dart';
import 'animated_ai_icon.dart';
class ChatHeadWidget extends StatelessWidget {
  const ChatHeadWidget({required this.subject,super.key});
  final SubjectModel subject;
  @override
  Widget build(BuildContext context) {
    final bool isRTL=context.locale.languageCode=='ar';
    return Column(
      crossAxisAlignment: .center,
      mainAxisAlignment: .start,
      children: [
        SubTitleText(text: "start_by_sending_message_or_question".tr(),align: .start,),
        Container(
          width: width.w,
          margin: .only(top: edge/2),
          padding: .all(edge),
          decoration: BoxDecoration(
              color: fadedBlackColor,
              borderRadius: .circular(radiusInput)
          ),
          child: Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              SizedBox(
                width: 70,
                height: 70,
                child: (subject.iconPath == null || subject.iconPath!.isEmpty)
                    ? SvgPicture.asset(Assets.svgsDefaultIcon)
                    : (subject.iconPath!.contains('svg'))
                        ? SvgPicture.network(subject.iconPath!)
                        : Image.network(subject.iconPath!, fit: BoxFit.contain),
              ),
              SizedBox(width: edge / 2),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: .center,
                  children: [
                    TitleText(text: subject.name ?? 'subject name', align: TextAlign.start, color: blue800,fontSize: 16,),
                    SizedBox(height: edge / 2),
                    SubTitleText(text:"${subject.gradeName}.${subject.term?.name?.getNameByContext(context)}" , align: TextAlign.start, color: blue500,fontSize: 16,),

                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: edge*2 ),
        const AnimatedAiIcon(width: 150),
        SizedBox(height: edge*2 ),
        Container(
          padding: .all(edge),
          alignment: .center,
          decoration: BoxDecoration(
            color: blackColor,
            borderRadius:.only(
              topLeft: .circular(keyboardRadius),
              topRight: .circular(keyboardRadius),
              bottomRight:isRTL? .circular(keyboardRadius):.circular(0),
              bottomLeft:isRTL? .circular(0):.circular(keyboardRadius),
            )
          ),
          child: SubTitleText(text: "zaki_grating".tr(),color: whiteColor,align: .start,fontWeight: FontWeight.w500,),
        )
      ],
    );
  }
}
