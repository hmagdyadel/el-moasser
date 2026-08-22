
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/widgets/drag_handle.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/html_latex_view.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../data/models/question_model.dart';

class SolutionStepsWidget extends StatelessWidget {
  const SolutionStepsWidget({super.key,required this.htmlText,required this.correctAnswers});
  final String htmlText;
  final List<AnswerModel> correctAnswers;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height.h*0.65,
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DragHandle(),
            SizedBox(height: edge / 2),
            Row(
              children: [
                SvgPicture.asset(Assets.svgsSolutionSteps,),
                SizedBox(width: 8),
                TitleText(text: "solution_steps".tr(),color: mainBlueColor,fontSize: 18)
              ],
            ),
            SizedBox(height: edge ),
            SubTitleText(text: "answer".tr()),
            SizedBox(height: edge ),
            Column(
              children:List.generate(correctAnswers.length, (index){
                return Container(
                  width: width.w,height: 50,
                  margin: .symmetric(vertical: edge/4),
                  padding: .symmetric(horizontal: edge/2),
                  alignment: .center,
                  decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: .circular(radiusInput),
                      border: Border.all(
                          color:mainGreenColor,width: 2)
                  ),
                  child:Row(
                    children:[

                      Container(
                        width: 30,
                        alignment: .center,
                        decoration: BoxDecoration(
                          shape: .circle,
                          color:mainGreenColor,
                        ),
                        child:TitleText(fontSize: 16,text: correctAnswers[index].letter??"",color:whiteColor ,) ,
                      ),
                      SizedBox(width: edge/2,),
                      Expanded(
                        child: HtmlLatexView(
                          htmlText:correctAnswers[index].answer! ,
                        ),
                      )
                    ]  ,
                  ),
                );
              }) ,
            ),

            SizedBox(height: edge ),
            HtmlLatexView(htmlText: htmlText),
            SizedBox(height: edge ),
            GoButton(fun: ()=>context.pop(), titleKey: "understood".tr()),
            SizedBox(height: edge ),
          ],
        ),
      ),
    );
  }
}