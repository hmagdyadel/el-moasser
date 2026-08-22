import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../landing/ui/widgets/qr_code_dialog_box.dart';
import '../../data/model/subject_list_response.dart';

class FreeSubjectContainer extends StatelessWidget {
  const FreeSubjectContainer({super.key,required this.subject});
  final SubjectModel subject;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()async{
        if (UserUtilities().isAuthenticated) {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            isDismissible: false,
            backgroundColor: Colors.transparent,
            builder: (_) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: const QrCodeDialogBox(),
              );
            },
          );
        }
        else {
          loginBottomSheet(context);
        }
      },
      child: Container(
       width: width.w,
        padding: .only(bottom: edge*0.7),
        decoration: BoxDecoration(
            color: mainBlueColor,
            borderRadius: BorderRadius.circular(radiusInner)
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Container(
                  margin: .only(top: edge*1.4),
                  child:Row(
                    children: [
                      SizedBox(width: edge,),
                      SvgPicture.asset(Assets.svgsFreeGift),
                      SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TitleText(
                              text: "open_free".tr(),
                              color: whiteColor,
                              fontSize: 16,
                              align: TextAlign.start,
                            ),
                            SizedBox(height: 4),
                            SubTitleText(
                              text: "open_free_hint".tr(),
                              color: whiteColor,
                              align: TextAlign.start,
                            ),
                          ],
                        ),
                      )
                    ],
                  )
                )
            ),
            SvgPicture.asset(!(context.locale.languageCode=="ar")?
            Assets.svgsFreeIconLeft:Assets.svgsFreeIcon),
          ],
        ),
      ),
    );
  }
}
