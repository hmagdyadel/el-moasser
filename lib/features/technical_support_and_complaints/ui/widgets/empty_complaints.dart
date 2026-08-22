import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';


class EmptyComplaints extends StatelessWidget {
  const EmptyComplaints({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(Assets.svgsNoComplaints),
          SizedBox(height: edge,),
          TitleText(text: "no_complaints".tr(),fontSize: 16,color: blue700,),
          SizedBox(height: edge*1.5,),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: edge),
            child: SubTitleText(text: "no_complaints_mess".tr(),fontSize: 16,color: blue500,maxLines: 2,),
          ),
          SizedBox(height: edge*2,),
          GoButton(fun: ()=>context.pop(), titleKey: "upload_complaints".tr(),btColor: secBlueColor,textColor: mainBlueColor,w: 160.w,)
        ],
      ),
    );
  }
}
