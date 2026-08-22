import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../../generated/assets.dart';
import '../../helpers/extensions.dart';
import '../../routing/routes.dart';
import 'drag_handle.dart';
import 'subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ShareAndRateBottomSheet extends StatelessWidget {
  final LearningObjectModel? losModel;

  const ShareAndRateBottomSheet({super.key, this.losModel});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(radius * 1.5),
        topRight: Radius.circular(radius * 1.5),
      ),
      child: Container(
        width: double.infinity,
        color: whiteColor,
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DragHandle(),
            SizedBox(height: edge * 1.5),
            PressScale(
              onTap: () {
                final shareLink = losModel?.shareLink;
                // Say something when the item carries no link instead of
                // swallowing the tap, which reads as a dead button.
                if (shareLink == null || shareLink.isEmpty) {
                  context.showErrorToast("share_link_unavailable".tr());
                  return;
                }
                SharePlus.instance.share(
                  ShareParams(
                    title: losModel?.name ?? 'share'.tr(),
                    text: shareLink,
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.all(edge * 0.8),
                decoration: BoxDecoration(
                  borderRadius: .circular(radiusInput),
                  color: blue50,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(Assets.svgsShare),
                    SizedBox(width: edge * 0.5),
                    SubTitleText(
                      text: "share".tr(),
                      color: blue800,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: edge * 0.4),
            PressScale(
              onTap: () {
                context.pushNamed(Routes.rateItemScreen, arguments: losModel);
              },
              child: Container(
                padding: EdgeInsets.all(edge * 0.8),
                decoration: BoxDecoration(
                  borderRadius: .circular(radiusInput),
                  color: blue50,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(Assets.svgsRate),
                    SizedBox(width: edge * 0.5),
                    SubTitleText(
                      text: "rate_item".tr(),
                      color: blue800,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: edge * 0.4),
            PressScale(
              onTap: () {
               context.pop("info");
              },
              child: Container(
                padding: EdgeInsets.all(edge * 0.8),
                decoration: BoxDecoration(
                  borderRadius: .circular(radiusInput),
                  color: blue50,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(Assets.svgsInfo),
                    SizedBox(width: edge * 0.5),
                    SubTitleText(
                      text: "item_information".tr(),
                      color: blue800,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),
            ),

           if(UserUtilities().userDataForActiveAccount?.userType==UserTypeEnum.teacher.name)
             ...[
               SizedBox(height: edge * 0.4),
               PressScale(
                 onTap: () {
                   context.pop("courseShare");
                 },
                 child: Container(
                   padding: EdgeInsets.all(edge * 0.8),
                   decoration: BoxDecoration(
                     borderRadius: .circular(radiusInput),
                     color: blue50,
                   ),
                   child: Row(
                     children: [
                       SvgPicture.asset(Assets.svgsShareToCourse),
                       SizedBox(width: edge * 0.5),
                       SubTitleText(
                         text: "share_to_courses".tr(),
                         color: blue800,
                         fontSize: 14,
                       ),
                     ],
                   ),
                 ),
               ),
             ],
            SizedBox(height: edge * 1.6),
          ],
        ),
      ),
    );
  }
}
