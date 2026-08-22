import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/device_utilities.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

AppBar chatAppBarAppBar(
  BuildContext context,
  SubjectModel? subject,
  bool subTitle, {
  VoidCallback? onBack,
}) {
  return AppBar(
    toolbarHeight: 80,
    backgroundColor: blackColor,
    elevation: 0,

    title: Column(
      crossAxisAlignment: .start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TitleText(text: "ask_al_moasser".tr(), color: Colors.white, fontSize: 18),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: subTitle
                ? Column(
                    key: const ValueKey('subtitle_visible'),
                    crossAxisAlignment: .start,
                    children: [
                      const SizedBox(height: 4),
                      SubTitleText(
                        text: "${subject?.name}.${subject?.gradeName}",
                        color: whiteColor,
                        fontSize: 14,
                      ),
                    ],
                  )
                : const SizedBox.shrink(key: ValueKey('subtitle_hidden')),
          ),
        ),
      ],
    ),

    leading: Row(
      children: [
        SizedBox(width: edge),
        PressScale(
          onTap: onBack ?? () => context.pop(),
          child: Container(
            width: 45,
            height: 45,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(Icons.arrow_back_ios_new_outlined, color: whiteColor, size: 20),
          ),
        ),
      ],
    ),

    centerTitle: false,
    leadingWidth: DeviceUtilities().isTablet(context) ? 90 : 70,

    actions: [
      // Container(
      //   padding: .all(8),
      //
      //   decoration: BoxDecoration(
      //     shape: .circle,
      //     color: Colors.white,
      //   ),
      //   child:  Center(child: SvgPicture.asset(Assets.svgsAIIcon),),
      // ),
      //  SizedBox(width: edge),
    ],
  );
}
