import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../home/ui/widget/switch_account_bottom_sheet.dart';
import '../../logic/scan_subject_cubit.dart';

class SubjectWarningWidget extends StatelessWidget {
  const SubjectWarningWidget({super.key,required this.code});
  final String code;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge),
      decoration: BoxDecoration(
        borderRadius: .circular(radiusInput),
        color: whiteColor
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XButton(onTap: ()=>context.pop()),
          SizedBox(height: edge),

          TitleText(
            text: "course_out_of_grade_title".tr(),
            color: mainBlueColor,
            fontSize: 18,
          ),
          SizedBox(height: edge/2),
          SubTitleText(text: "course_out_of_grade_message".tr(),align: .start,),
          SizedBox(height: edge),

          Row(
            children: [
              Expanded(
                child: GoButton(
                  fun: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) => SwitchAccountBottomSheet(),
                    );
                  },
                  titleKey: "change_account".tr(),
                  fontSize: 12,

                ),
              ),
              SizedBox(width: 8,),
              Expanded(
                child: GoButton(
                  fun: () {
                    context.read<ScanSubjectCubit>().addScannedSubject(code,1);
                    context.pop();
                  },
                  titleKey: "add_to_my_courses".tr(),
                  btColor: secBlueColor,
                  textColor: mainBlueColor,
                  fontSize: 12,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}
