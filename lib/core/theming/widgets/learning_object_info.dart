import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../helpers/extensions.dart';
import 'subtitle_text.dart';

class LearningObjectInfo extends StatelessWidget {
  final LearningObjectModel? losModel;

  const LearningObjectInfo({super.key, this.losModel});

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
            SizedBox(height: edge * 1.5),
            XButton(onTap: ()=>context.pop()),
            SizedBox(height: edge ),
            TitleText(text: "item_information".tr(),color: mainBlueColor,fontSize: 18,),
            SizedBox(height: edge * .8),
            Container(
              padding: .symmetric(horizontal: edge*0.65,vertical: edge*0.85),
              decoration: BoxDecoration(
                color: blue50,
                borderRadius: .circular(radiusInput)
              ),
              child: Row(
                children: [
                  if (losModel?.type?.icon != null && losModel!.type!.icon!.isNotEmpty)
                    SvgPicture.network(
                      losModel?.type?.icon ?? '',
                      width: 24,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.error, color: blue300);
                      },
                    ),

                    SizedBox(width: 8,),
                  Expanded(
                    child: SubTitleText(
                      text: losModel?.name ?? "",
                      color: blue800,
                      fontSize: 13,
                      align: TextAlign.start,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: edge * 0.4),
            SubTitleText(text: losModel?.description??"",align: .start,),
            SizedBox(height: edge * 2.5),

          ],
        ),
      ),
    );
  }
}
