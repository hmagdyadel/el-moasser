
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/widgets/drag_handle.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../../../generated/assets.dart';
import '../../logic/quiz_cubit.dart';

class QuizWarningWidget extends StatelessWidget {
  const QuizWarningWidget({super.key,});

  @override
  Widget build(BuildContext context) {
    final quizCubit=context.read<QuizCubit>();
    final deductionPoint=quizCubit.quizResponse?.metadata?.deductionPoints??0;
    final reminingPoints=(UserUtilities().userDataForActiveAccount?.points??0)-deductionPoint;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DragHandle(),
          SizedBox(height: edge / 2),
          Row(
            children: [
              SvgPicture.asset(Assets.svgsIdea),
              SizedBox(width: 8),
              TitleText(text: "solution_idea".tr(),color: mainBlueColor,fontSize: 18)
            ],
          ),
          SizedBox(height: edge ),
          RichText(
            text: TextSpan(
            //  style: TextStyle(color: Colors.black, fontSize: 16),
              children: [
                TextSpan(text: "points_deduction_title".tr(),style: TextStyle(color: mode800,fontSize: 16,fontFamily: fontName)),
                 WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child:Container(
                    width: 36,height: 18,
                    margin: .symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                        color: mainYellowColor,
                        borderRadius: .circular(20)
                    ),
                    child: Row(
                      crossAxisAlignment: .center,mainAxisAlignment: .center,
                      children: [
                        SubTitleText(text: deductionPoint.toString(),fontSize: 12,color: whiteColor,),
                        SizedBox(width: 2,),
                        SvgPicture.asset(Assets.svgsDeductionPoints,)
                      ],
                    ),
                  ),
                ),

                TextSpan(text: "points_deduction_message".tr(args: [reminingPoints.toString()]),style: TextStyle(color: mode800,fontSize: 16,fontFamily: fontName)),

              ],
            ),
          ),
          SizedBox(height: edge ),
          GoButton(fun: (){
            if(reminingPoints>0) {
              context.pop(true);
            }
            else{
              context.pop();
              context.showErrorToast("not_enough_points_for_solution_hint".tr());

            }
          }, titleKey: "view_solution_hint".tr()),
          SizedBox(height: edge ),
        ],
      ),
    );
  }
}