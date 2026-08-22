import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../generated/assets.dart';
import '../../subjects/data/model/subject_list_response.dart';

class GuestChatWidget extends StatelessWidget {
  const GuestChatWidget({required this.subject, super.key});

  final SubjectModel subject;

  @override
  Widget build(BuildContext context) {
    return Container(
      //  height: 135,
      width: width.w,
      height: height.h,
      padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(Assets.imagesChatBackground), fit: .cover),
      ),
      child: Column(
        crossAxisAlignment: .center,
        children: [
          SubTitleText(text: "login_or_create_account_now".tr(), align: .start),
          SizedBox(height: edge),
          SvgPicture.asset(Assets.svgsAIIcon, width: 150),
          Container(
            width: width.w,
            margin: .only(top: edge / 2),
            padding: .all(edge),
            decoration: BoxDecoration(color: fadedBlackColor, borderRadius: .circular(radiusInput)),
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                buildFeature("learning_videos".tr()),
                buildFeature("general_library".tr()),
                buildFeature("big_collection".tr()),
              ],
            ),
          ),
          SizedBox(height: edge),
          GoButton(fun: () => NavigationService.handleLogout(), titleKey: "login".tr(), btColor: aiColor),
          SizedBox(height: edge),
        ],
      ),
    );
  }

  Widget buildFeature(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(
          Assets.svgsRightOrangeIcon,
          width: 18,
          height: 18,
          colorFilter: ColorFilter.mode(aiColor, BlendMode.srcIn),
        ),
        SizedBox(width: edge / 4),
        Expanded(
          child: SubTitleText(text: text, align: TextAlign.start),
        ),
      ],
    );
  }
}
